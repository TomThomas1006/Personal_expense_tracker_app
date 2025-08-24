// lib/features/transactions/presentation/screens/add_transaction_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_event.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_state.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_event.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants
import 'package:expense_tracker/features/transactions/domain/entities/expense.dart'; // Import Expense

class AddTransactionScreen extends StatefulWidget {
  final dynamic transaction; // Can be Expense or Income for editing
  const AddTransactionScreen({super.key, this.transaction});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  String? _selectedType;
  String? _selectedCategory;
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _transactionId; // To store ID if editing

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  bool get isEditing => widget.transaction != null;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: kDefaultAnimationDuration,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    _animationController.forward();

    if (isEditing) {
      _transactionId = widget.transaction.id;
      _selectedType = widget.transaction is Expense ? 'Expense' : 'Income';
      _selectedCategory = widget.transaction.category;
      _descriptionController.text = widget.transaction.description;
      _amountController.text = widget.transaction.amount.toString();
      _selectedDate = widget.transaction.date;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _presentDatePicker() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddTransactionBloc>(
      create: (context) => GetIt.instance<AddTransactionBloc>(),
      child: Scaffold(
        appBar: AppBar(title: Text(isEditing ? 'Edit Transaction' : 'Add Transaction')),
        body: SlideTransition(
          position: _slideAnimation,
          child: BlocConsumer<AddTransactionBloc, AddTransactionState>(
            listener: (context, state) {
              if (state is AddTransactionSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(isEditing ? 'Transaction updated successfully!' : 'Transaction added successfully!')),
                );
                // Refresh home page data
                BlocProvider.of<HomePageBloc>(context).add(const GetHomePageData());
                Navigator.of(context).pop();
              } else if (state is AddTransactionError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: ${state.message}')),
                );
              }
            },
            builder: (context, state) {
              if (state is AddTransactionLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              return Padding(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      DropdownButtonFormField<String>(
                        value: _selectedType,
                        hint: const Text('Select Type (Expense/Income)'),
                        items: const ['Expense', 'Income'].map((String type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedType = newValue;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Please select a type' : null,
                        decoration: const InputDecoration( // Use theme's InputDecorationTheme
                          labelText: 'Type',
                        ),
                      ),
                      const SizedBox(height: kDefaultPadding),
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        hint: const Text('Select Category'),
                        items: const ['Food', 'Transport', 'Shopping', 'Salary', 'Others']
                            .map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedCategory = newValue;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Please select a category' : null,
                        decoration: const InputDecoration( // Use theme's InputDecorationTheme
                          labelText: 'Category',
                        ),
                      ),
                      const SizedBox(height: kDefaultPadding),
                      TextFormField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Please enter a description' : null,
                      ),
                      const SizedBox(height: kDefaultPadding),
                      TextFormField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Amount',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter an amount';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: kDefaultPadding),
                      ListTile(
                        leading: Icon(Icons.calendar_today, color: kPrimaryColor),
                        title: Text(
                          'Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        onTap: _presentDatePicker,
                      ),
                      const SizedBox(height: kDefaultPadding),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: Icon(isEditing ? Icons.save : Icons.add), // Dynamic icon
                          label: Text(isEditing ? 'Update Transaction' : 'Add Transaction'),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (isEditing) {
                                BlocProvider.of<AddTransactionBloc>(context).add(
                                  UpdateExistingTransaction(
                                    id: _transactionId!,
                                    type: _selectedType!,
                                    category: _selectedCategory!,
                                    description: _descriptionController.text,
                                    amount: double.parse(_amountController.text),
                                    date: _selectedDate,
                                  ),
                                );
                              } else {
                                BlocProvider.of<AddTransactionBloc>(context).add(
                                  AddNewTransaction(
                                    type: _selectedType!,
                                    category: _selectedCategory!,
                                    description: _descriptionController.text,
                                    amount: double.parse(_amountController.text),
                                    date: _selectedDate,
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
