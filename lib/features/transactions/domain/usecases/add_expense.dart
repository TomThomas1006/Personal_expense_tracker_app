// lib/features/transactions/domain/usecases/add_expense.dart
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class AddExpense {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  AddExpense(this.repository, this.auth);

  Future<void> call(Expense expense) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.addExpense(expense, userId);
  }
}







