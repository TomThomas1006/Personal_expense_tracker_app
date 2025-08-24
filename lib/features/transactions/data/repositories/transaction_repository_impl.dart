// lib/features/transactions/data/repositories/transaction_repository_impl.dart
import 'package:expense_tracker/features/transactions/data/datasources/transaction_local_data_source.dart';
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:expense_tracker/features/transactions/data/datasources/transaction_remote_data_source.dart'; // Import remote data source
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource; // Keep for now, but will be removed
  final TransactionRemoteDataSource remoteDataSource;
  final FirebaseAuth auth;

  TransactionRepositoryImpl({required this.localDataSource, required this.remoteDataSource, required this.auth});

  @override
  Future<void> addExpense(Expense expense, String userId) async {
    return await remoteDataSource.addExpense(expense, userId);
  }

  @override
  Future<void> addIncome(Income income, String userId) async {
    return await remoteDataSource.addIncome(income, userId);
  }

  @override
  Future<void> updateExpense(Expense expense, String userId) async {
    return await remoteDataSource.updateExpense(expense, userId);
  }

  @override
  Future<void> updateIncome(Income income, String userId) async {
    return await remoteDataSource.updateIncome(income, userId);
  }

  @override
  Future<List<Expense>> getExpenses(String userId) async {
    return await remoteDataSource.getExpenses(userId);
  }

  @override
  Future<List<Income>> getIncomes(String userId) async {
    return await remoteDataSource.getIncomes(userId);
  }

  @override
  Future<double> getTotalBalance(String userId) async {
    final expenses = await remoteDataSource.getExpenses(userId);
    final incomes = await remoteDataSource.getIncomes(userId);

    final totalExpense = expenses.fold(0.0, (sum, item) => sum + item.amount);
    final totalIncome = incomes.fold(0.0, (sum, item) => sum + item.amount);

    return totalIncome - totalExpense;
  }

  @override
  Future<void> deleteTransaction(String transactionId, String userId) async {
    return await remoteDataSource.deleteTransaction(transactionId, userId);
  }
}







