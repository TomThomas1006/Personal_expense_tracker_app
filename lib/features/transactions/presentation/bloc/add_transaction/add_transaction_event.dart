import 'package:equatable/equatable.dart';

abstract class AddTransactionEvent extends Equatable {
  const AddTransactionEvent();

  @override
  List<Object> get props => [];
}

class AddNewTransaction extends AddTransactionEvent {
  final String type;
  final String category;
  final String description;
  final double amount;
  final DateTime date;

  const AddNewTransaction({
    required this.type,
    required this.category,
    required this.description,
    required this.amount,
    required this.date,
  });

  @override
  List<Object> get props => [type, category, description, amount, date];
}

class UpdateExistingTransaction extends AddTransactionEvent {
  final String id;
  final String type;
  final String category;
  final String description;
  final double amount;
  final DateTime date;

  const UpdateExistingTransaction({
    required this.id,
    required this.type,
    required this.category,
    required this.description,
    required this.amount,
    required this.date,
  });

  @override
  List<Object> get props => [id, type, category, description, amount, date];
}






