// lib/features/transactions/domain/entities/income.dart
import 'package:equatable/equatable.dart';

class Income extends Equatable {
  final String id;
  final String category;
  final String description;
  final DateTime date;
  final double amount;

  const Income({
    required this.id,
    required this.category,
    required this.description,
    required this.date,
    required this.amount,
  });

  @override
  List<Object?> get props => [id, category, description, date, amount];
}







