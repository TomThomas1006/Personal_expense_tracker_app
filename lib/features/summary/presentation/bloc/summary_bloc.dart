import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_total_balance.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_expenses.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_incomes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter enum

part 'summary_event.dart';
part 'summary_state.dart';

class SummaryBloc extends Bloc<SummaryEvent, SummaryState> {
  final GetTotalBalance getTotalBalance;
  final GetExpenses getExpenses;
  final GetIncomes getIncomes;
  final FirebaseAuth auth;

  SummaryBloc({
    required this.getTotalBalance,
    required this.getExpenses,
    required this.getIncomes,
    required this.auth,
  }) : super(SummaryInitial()) {
    on<GetSummaryData>((event, emit) => _onGetSummaryData(event, emit, event.filter));
    on<ChangeSummaryFilter>(_onChangeSummaryFilter);
  }

  Future<void> _onGetSummaryData(
    GetSummaryData event,
    Emitter<SummaryState> emit,
    ChartFilter? filter,
  ) async {
    emit(SummaryLoading());
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        emit(const SummaryError(message: 'User not logged in.'));
        return;
      }

      ChartFilter currentFilter = filter ?? (state is SummaryLoaded ? (state as SummaryLoaded).currentFilter : ChartFilter.daily);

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

      final allExpenses = await getExpenses();
      final allIncomes = await getIncomes();

      final filteredExpenses = allExpenses.where((expense) =>
          expense.date.isAfter(startDate.subtract(const Duration(days: 1))) && expense.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();
      final filteredIncomes = allIncomes.where((income) =>
          income.date.isAfter(startDate.subtract(const Duration(days: 1))) && income.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();

      final totalExpense = filteredExpenses.fold(0.0, (sum, item) => sum + item.amount);
      final totalIncome = filteredIncomes.fold(0.0, (sum, item) => sum + item.amount);
      final netBalance = totalIncome - totalExpense;

      final Map<String, double> expensesByCategory = {};
      for (var expense in filteredExpenses) {
        expensesByCategory.update(expense.category, (value) => value + expense.amount, ifAbsent: () => expense.amount);
      }

      emit(SummaryLoaded(
        totalIncome: totalIncome,
        totalExpense: totalExpense,
        netBalance: netBalance,
        expensesByCategory: expensesByCategory,
        currentFilter: currentFilter,
      ));
    } catch (e) {
      emit(SummaryError(message: e.toString()));
    }
  }

  Future<void> _onChangeSummaryFilter(
    ChangeSummaryFilter event,
    Emitter<SummaryState> emit,
  ) async {
    await _onGetSummaryData(GetSummaryData(filter: event.filter), emit, event.filter);
  }
}
