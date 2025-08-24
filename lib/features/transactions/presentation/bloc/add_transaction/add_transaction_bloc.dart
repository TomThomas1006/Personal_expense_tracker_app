// lib/features/transactions/presentation/bloc/add_transaction/add_transaction_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart';
import 'package:expense_tracker/features/transactions/domain/entities/income.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/add_expense.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/add_income.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_event.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_state.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth
import 'package:uuid/uuid.dart'; // Keep Uuid for local ID generation before sending to Firebase
import 'package:expense_tracker/features/transactions/domain/usecases/update_transaction.dart'; // Import UpdateTransaction

class AddTransactionBloc extends Bloc<AddTransactionEvent, AddTransactionState> {
  final AddExpense addExpense;
  final AddIncome addIncome;
  final FirebaseAuth auth;
  final UpdateTransaction updateTransaction;

  AddTransactionBloc({
    required this.addExpense,
    required this.addIncome,
    required this.auth,
    required this.updateTransaction,
  }) : super(AddTransactionInitial()) {
    on<AddNewTransaction>(_onAddNewTransaction);
    on<UpdateExistingTransaction>(_onUpdateExistingTransaction);
  }

  Future<void> _onAddNewTransaction(
    AddNewTransaction event,
    Emitter<AddTransactionState> emit,
  ) async {
    emit(AddTransactionLoading());
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        emit(const AddTransactionError(message: 'User not logged in.'));
        return;
      }

      if (event.type == 'Expense') {
        final expense = Expense(
          id: const Uuid().v4(), // Generate ID here or let remote data source handle it
          category: event.category,
          description: event.description,
          date: event.date,
          amount: event.amount,
        );
        await addExpense(expense);
      } else if (event.type == 'Income') {
        final income = Income(
          id: const Uuid().v4(), // Generate ID here or let remote data source handle it
          category: event.category,
          description: event.description,
          date: event.date,
          amount: event.amount,
        );
        await addIncome(income);
      }
      emit(AddTransactionSuccess());
    } catch (e) {
      emit(AddTransactionError(message: e.toString()));
    }
  }

  Future<void> _onUpdateExistingTransaction(
    UpdateExistingTransaction event,
    Emitter<AddTransactionState> emit,
  ) async {
    emit(AddTransactionLoading());
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        emit(const AddTransactionError(message: 'User not logged in.'));
        return;
      }

      if (event.type == 'Expense') {
        final expense = Expense(
          id: event.id,
          category: event.category,
          description: event.description,
          date: event.date,
          amount: event.amount,
        );
        await updateTransaction(expense: expense);
      } else if (event.type == 'Income') {
        final income = Income(
          id: event.id,
          category: event.category,
          description: event.description,
          date: event.date,
          amount: event.amount,
        );
        await updateTransaction(income: income);
      }
      emit(AddTransactionSuccess());
    } catch (e) {
      emit(AddTransactionError(message: e.toString()));
    }
  }
}






