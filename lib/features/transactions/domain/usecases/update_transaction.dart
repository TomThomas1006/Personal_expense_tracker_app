import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UpdateTransaction {
  final TransactionRepository repository;
  final FirebaseAuth auth;

  UpdateTransaction(this.repository, this.auth);

  Future<void> call({Expense? expense, Income? income}) async {
    final userId = auth.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in.');
    }

    if (expense != null) {
      return await repository.updateExpense(expense, userId);
    } else if (income != null) {
      return await repository.updateIncome(income, userId);
    } else {
      throw Exception('No transaction provided for update.');
    }
  }
}
