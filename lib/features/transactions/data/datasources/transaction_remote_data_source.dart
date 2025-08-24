import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:uuid/uuid.dart'; // Import uuid for generating unique IDs

abstract class TransactionRemoteDataSource {
  Future<void> addExpense(Expense expense, String userId);
  Future<void> addIncome(Income income, String userId);
  Future<List<Expense>> getExpenses(String userId);
  Future<List<Income>> getIncomes(String userId);
  Future<void> deleteTransaction(String transactionId, String userId);
  Future<void> updateExpense(Expense expense, String userId);
  Future<void> updateIncome(Income income, String userId);
}

class TransactionRemoteDataSourceImpl implements TransactionRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;
  final Uuid uuid;

  TransactionRemoteDataSourceImpl({required this.firestore, required this.auth, required this.uuid});

  @override
  Future<void> addExpense(Expense expense, String userId) async {
    final transactionId = uuid.v4();
    await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .doc(transactionId)
        .set({
      'id': transactionId,
      'description': expense.description,
      'amount': expense.amount,
      'date': expense.date.toIso8601String(),
      'category': expense.category,
      'type': 'expense',
    });
  }

  @override
  Future<void> addIncome(Income income, String userId) async {
    final transactionId = uuid.v4();
    await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .doc(transactionId)
        .set({
      'id': transactionId,
      'description': income.description,
      'amount': income.amount,
      'date': income.date.toIso8601String(),
      'category': income.category,
      'type': 'income',
    });
  }

  @override
  Future<List<Expense>> getExpenses(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .where('type', isEqualTo: 'expense')
        .orderBy('date', descending: true)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Expense(
        id: data['id'],
        description: data['description'],
        amount: (data['amount'] as num).toDouble(),
        date: DateTime.parse(data['date']),
        category: data['category'],
      );
    }).toList();
  }

  @override
  Future<List<Income>> getIncomes(String userId) async {
    final snapshot = await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .where('type', isEqualTo: 'income')
        .orderBy('date', descending: true)
        .get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Income(
        id: data['id'],
        description: data['description'],
        amount: (data['amount'] as num).toDouble(),
        date: DateTime.parse(data['date']),
        category: data['category'],
      );
    }).toList();
  }

  @override
  Future<void> deleteTransaction(String transactionId, String userId) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .doc(transactionId)
        .delete();
  }

  @override
  Future<void> updateExpense(Expense expense, String userId) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .doc(expense.id)
        .update({
      'description': expense.description,
      'amount': expense.amount,
      'date': expense.date.toIso8601String(),
      'category': expense.category,
      'type': 'expense',
    });
  }

  @override
  Future<void> updateIncome(Income income, String userId) async {
    await firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .doc(income.id)
        .update({
      'description': income.description,
      'amount': income.amount,
      'date': income.date.toIso8601String(),
      'category': income.category,
      'type': 'income',
    });
  }
}
