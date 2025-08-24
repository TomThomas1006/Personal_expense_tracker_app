// lib/features/transactions/domain/usecases/get_incomes.dart
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class GetIncomes {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  GetIncomes(this.repository, this.auth);

  Future<List<Income>> call() async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.getIncomes(userId);
  }
}







