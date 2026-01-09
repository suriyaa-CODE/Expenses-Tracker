import 'package:flutter/material.dart';
import 'package:flutter_3/main.dart';
import 'package:flutter_3/models/expense.dart';

class ExpenseItem extends StatelessWidget {
  ExpenseItem(this.expense, {super.key});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isDarkMode(context)
          ? kDarkColorScheme.onSecondaryContainer
          : kColorScheme.onSecondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(expense.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  '₹${expense.amount.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: isDarkMode(context)
                        ? kDarkColorScheme.background
                        : kColorScheme.background,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      categoryIcon[expense.category],
                      color: isDarkMode(context)
                          ? kDarkColorScheme.background
                          : kColorScheme.background,
                    ),
                    SizedBox(width: 8),
                    Text(
                      expense.formattedDate,
                      style: TextStyle(
                        color: isDarkMode(context)
                            ? kDarkColorScheme.background
                            : kColorScheme.background,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
