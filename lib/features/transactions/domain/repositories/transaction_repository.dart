// lib/features/transactions/domain/repositories/transaction_repository.dart
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';

abstract class TransactionRepository {
  Future<void> addExpense(Expense expense, String userId);
  Future<void> addIncome(Income income, String userId);
  Future<void> updateExpense(Expense expense, String userId);
  Future<void> updateIncome(Income income, String userId);
  Future<List<Expense>> getExpenses(String userId);
  Future<List<Income>> getIncomes(String userId);
  Future<double> getTotalBalance(String userId);
  Future<void> deleteTransaction(String transactionId, String userId);
}







