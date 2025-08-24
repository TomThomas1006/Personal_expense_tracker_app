// lib/features/transactions/domain/usecases/get_expenses.dart
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class GetExpenses {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  GetExpenses(this.repository, this.auth);

  Future<List<Expense>> call() async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.getExpenses(userId);
  }
}







