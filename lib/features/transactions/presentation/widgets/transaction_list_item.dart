import 'package:flutter/material.dart';
import 'package:expense_tracker/core/constants/constants.dart';

class TransactionListItem extends StatelessWidget {
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final bool isExpense;
  final VoidCallback? onTap; // Add onTap callback

  const TransactionListItem({
    super.key,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.isExpense,
    this.onTap, // Add to constructor
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: kDefaultAnimationDuration,
      opacity: 1.0,
      child: InkWell(
        onTap: onTap, // Assign onTap here
        borderRadius: BorderRadius.circular(kDefaultBorderRadius), // Match card border radius
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: kSmallBorderRadius),
          child: Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: kSmallBorderRadius),
                    Text(
                      category,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: kSmallBorderRadius),
                    Text(
                      '${date.day}/${date.month}/${date.year}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                Text(
                  '${isExpense ? '-' : '+'}\$${amount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isExpense ? kErrorColor : kSuccessColor,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}






