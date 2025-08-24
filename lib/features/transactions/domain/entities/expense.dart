// lib/features/transactions/domain/entities/expense.dart
import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  final String id;
  final String category;
  final String description;
  final DateTime date;
  final double amount;

  const Expense({
    required this.id,
    required this.category,
    required this.description,
    required this.date,
    required this.amount,
  });

  @override
  List<Object?> get props => [id, category, description, date, amount];
}







