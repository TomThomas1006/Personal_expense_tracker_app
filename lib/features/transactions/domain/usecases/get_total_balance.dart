// lib/features/transactions/domain/usecases/get_total_balance.dart
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class GetTotalBalance {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  GetTotalBalance(this.repository, this.auth);

  Future<double> call() async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.getTotalBalance(userId);
  }
}







