// lib/features/transactions/domain/usecases/add_income.dart
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class AddIncome {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  AddIncome(this.repository, this.auth);

  Future<void> call(Income income) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.addIncome(income, userId);
  }
}







