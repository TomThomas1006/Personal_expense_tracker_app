part of 'summary_bloc.dart';

abstract class SummaryState extends Equatable {
  const SummaryState();

  @override
  List<Object?> get props => [];
}

class SummaryInitial extends SummaryState {}

class SummaryLoading extends SummaryState {}

class SummaryLoaded extends SummaryState {
  final double totalIncome;
  final double totalExpense;
  final double netBalance;
  final Map<String, double> expensesByCategory;
  final ChartFilter currentFilter;

  const SummaryLoaded({
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
    required this.expensesByCategory,
    this.currentFilter = ChartFilter.daily,
  });

  SummaryLoaded copyWith({
    double? totalIncome,
    double? totalExpense,
    double? netBalance,
    Map<String, double>? expensesByCategory,
    ChartFilter? currentFilter,
  }) {
    return SummaryLoaded(
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpense: totalExpense ?? this.totalExpense,
      netBalance: netBalance ?? this.netBalance,
      expensesByCategory: expensesByCategory ?? this.expensesByCategory,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }

  @override
  List<Object?> get props => [totalIncome, totalExpense, netBalance, expensesByCategory, currentFilter];
}

class SummaryError extends SummaryState {
  final String message;

  const SummaryError({required this.message});

  @override
  List<Object?> get props => [message];
}
