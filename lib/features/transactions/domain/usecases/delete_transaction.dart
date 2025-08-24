import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DeleteTransaction {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  DeleteTransaction(this.repository, this.auth);

  Future<void> call(String transactionId) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }
    return await repository.deleteTransaction(transactionId, userId);
  }
}
