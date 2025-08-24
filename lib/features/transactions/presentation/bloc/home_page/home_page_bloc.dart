// lib/features/transactions/presentation/bloc/home_page/home_page_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_expenses.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_incomes.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_total_balance.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_event.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_state.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final GetExpenses getExpenses;
  final GetIncomes getIncomes;
  final GetTotalBalance getTotalBalance;
  final FirebaseAuth auth;

  HomePageBloc({
    required this.getExpenses,
    required this.getIncomes,
    required this.getTotalBalance,
    required this.auth,
  }) : super(HomePageInitial()) {
    on<GetHomePageData>((event, emit) => _onGetHomePageData(event, emit, event.filter)); // Modified to pass filter
    on<ChangeChartFilter>(_onChangeChartFilter);
  }

  Future<void> _onGetHomePageData(
    GetHomePageData event,
    Emitter<HomePageState> emit,
    ChartFilter? filter,
  ) async {
    emit(HomePageLoading());
    print('HomePageBloc: Emitted HomePageLoading'); // Log for debugging
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        emit(const HomePageError(message: 'User not logged in.'));
        return;
      }

      final allExpenses = await getExpenses();
      final allIncomes = await getIncomes();
      final totalBalance = await getTotalBalance();

      ChartFilter currentFilter = filter ?? (state is HomePageLoaded ? (state as HomePageLoaded).currentFilter : ChartFilter.daily);

      // Calculate date range based on currentFilter
      DateTime now = DateTime.now();
      DateTime startDate;
      DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59); // End of today

      switch (currentFilter) {
        case ChartFilter.daily:
          startDate = DateTime(now.year, now.month, now.day);
          break;
        case ChartFilter.weekly:
          startDate = now.subtract(Duration(days: now.weekday - 1)); // Start of the week (Monday)
          startDate = DateTime(startDate.year, startDate.month, startDate.day);
          break;
        case ChartFilter.monthly:
          startDate = DateTime(now.year, now.month, 1); // Start of the month
          break;
      }

      // Filter transactions within the selected date range
      final filteredExpenses = allExpenses.where((expense) =>
          expense.date.isAfter(startDate.subtract(const Duration(days: 1))) && expense.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();
      final filteredIncomes = allIncomes.where((income) =>
          income.date.isAfter(startDate.subtract(const Duration(days: 1))) && income.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();

      final totalExpense = filteredExpenses.fold(0.0, (sum, item) => sum + item.amount);
      final totalIncome = filteredIncomes.fold(0.0, (sum, item) => sum + item.amount);

      // Aggregate data for the chart
      Map<DateTime, double> expensesChartData = {};
      Map<DateTime, double> incomesChartData = {};

      // Initialize chart data with 0 for all relevant points in the period
      switch (currentFilter) {
        case ChartFilter.daily:
          // For daily, we can represent a single point (today)
          expensesChartData[DateTime(now.year, now.month, now.day)] = 0.0;
          incomesChartData[DateTime(now.year, now.month, now.day)] = 0.0;
          break;
        case ChartFilter.weekly:
          // Initialize 7 days of the week
          for (int i = 0; i < 7; i++) {
            DateTime date = DateTime(startDate.year, startDate.month, startDate.day).add(Duration(days: i));
            expensesChartData[date] = 0.0;
            incomesChartData[date] = 0.0;
          }
          break;
        case ChartFilter.monthly:
          // Initialize all days of the month
          int daysInMonth = DateTime(now.year, now.month + 1, 0).day;
          for (int i = 1; i <= daysInMonth; i++) {
            DateTime date = DateTime(now.year, now.month, i);
            expensesChartData[date] = 0.0;
            incomesChartData[date] = 0.0;
          }
          break;
      }

      for (var expense in filteredExpenses) {
        DateTime dateKey;
        switch (currentFilter) {
          case ChartFilter.daily:
            dateKey = DateTime(expense.date.year, expense.date.month, expense.date.day);
            break;
          case ChartFilter.weekly:
            // For weekly, map to the start of the day for consistent keys
            dateKey = DateTime(expense.date.year, expense.date.month, expense.date.day);
            break;
          case ChartFilter.monthly:
            dateKey = DateTime(expense.date.year, expense.date.month, expense.date.day);
            break;
        }
        expensesChartData.update(dateKey, (value) => value + expense.amount, ifAbsent: () => expense.amount);
      }
      for (var income in filteredIncomes) {
        DateTime dateKey;
        switch (currentFilter) {
          case ChartFilter.daily:
            dateKey = DateTime(income.date.year, income.date.month, income.date.day);
            break;
          case ChartFilter.weekly:
            dateKey = DateTime(income.date.year, income.date.month, income.date.day);
            break;
          case ChartFilter.monthly:
            dateKey = DateTime(income.date.year, income.date.month, income.date.day);
            break;
        }
        incomesChartData.update(dateKey, (value) => value + income.amount, ifAbsent: () => income.amount);
      }

      emit(HomePageLoaded(
        recentExpenses: filteredExpenses,
        recentIncomes: filteredIncomes,
        totalBalance: totalBalance,
        totalIncome: totalIncome,
        totalExpense: totalExpense,
        currentFilter: currentFilter,
        expensesChartData: expensesChartData,
        incomesChartData: incomesChartData,
      ));
      print('HomePageBloc: Emitted HomePageLoaded with data'); // Log for debugging
    } catch (e) {
      emit(HomePageError(message: e.toString()));
      print('HomePageBloc: Emitted HomePageError: ${e.toString()}'); // Log for debugging
    }
  }

  Future<void> _onChangeChartFilter(
    ChangeChartFilter event,
    Emitter<HomePageState> emit,
  ) async {
    // Re-fetch data with the new filter
    await _onGetHomePageData(const GetHomePageData(), emit, event.filter);
  }
}




