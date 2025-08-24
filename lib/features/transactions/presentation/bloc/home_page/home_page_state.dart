// lib/features/transactions/presentation/bloc/home_page/home_page_state.dart
import 'package:equatable/equatable.dart';
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter

abstract class HomePageState extends Equatable {
  const HomePageState();

  @override
  List<Object?> get props => [];
}

class HomePageInitial extends HomePageState {}

class HomePageLoading extends HomePageState {}

class HomePageLoaded extends HomePageState {
  final List<Expense> recentExpenses;
  final List<Income> recentIncomes;
  final double totalBalance;
  final double totalIncome;
  final double totalExpense;
  final ChartFilter currentFilter;
  final Map<DateTime, double> expensesChartData; // Aggregated expenses for chart
  final Map<DateTime, double> incomesChartData; // Aggregated incomes for chart

  const HomePageLoaded({
    required this.recentExpenses,
    required this.recentIncomes,
    required this.totalBalance,
    required this.totalIncome,
    required this.totalExpense,
    this.currentFilter = ChartFilter.daily,
    required this.expensesChartData,
    required this.incomesChartData,
  });

  HomePageLoaded copyWith({
    List<Expense>? recentExpenses,
    List<Income>? recentIncomes,
    double? totalBalance,
    double? totalIncome,
    double? totalExpense,
    ChartFilter? currentFilter,
    Map<DateTime, double>? expensesChartData,
    Map<DateTime, double>? incomesChartData,
  }) {
    return HomePageLoaded(
      recentExpenses: recentExpenses ?? this.recentExpenses,
      recentIncomes: recentIncomes ?? this.recentIncomes,
      totalBalance: totalBalance ?? this.totalBalance,
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpense: totalExpense ?? this.totalExpense,
      currentFilter: currentFilter ?? this.currentFilter,
      expensesChartData: expensesChartData ?? this.expensesChartData,
      incomesChartData: incomesChartData ?? this.incomesChartData,
    );
  }

  @override
  List<Object?> get props => [
        recentExpenses,
        recentIncomes,
        totalBalance,
        totalIncome,
        totalExpense,
        currentFilter,
        expensesChartData,
        incomesChartData,
      ];
}

class HomePageError extends HomePageState {
  final String message;

  const HomePageError({required this.message});

  @override
  List<Object?> get props => [message];
}




