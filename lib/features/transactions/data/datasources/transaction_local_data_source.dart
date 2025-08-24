// lib/features/transactions/data/datasources/transaction_local_data_source.dart
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';

abstract class TransactionLocalDataSource {
  Future<void> addExpense(Expense expense);
  Future<void> addIncome(Income income);
  Future<List<Expense>> getExpenses();
  Future<List<Income>> getIncomes();
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  final List<Expense> _expenses = [];
  final List<Income> _incomes = [];

  @override
  Future<void> addExpense(Expense expense) async {
    _expenses.add(expense);
  }

  @override
  Future<void> addIncome(Income income) async {
    _incomes.add(income);
  }

  @override
  Future<List<Expense>> getExpenses() async {
    return Future.value(List.from(_expenses));
  }

  @override
  Future<List<Income>> getIncomes() async {
    return Future.value(List.from(_incomes));
  }
}







