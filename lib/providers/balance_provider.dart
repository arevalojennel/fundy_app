// lib/providers/balance_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'savings_provider.dart';
import 'expenses_provider.dart';

// Main balance provider
final balanceProvider = Provider<double>((ref) {
  final totalSavings = ref.watch(totalSavingsProvider);
  final totalExpenses = ref.watch(totalExpensesProvider);
  return totalSavings - totalExpenses;
});

// Stats provider
final statsProvider = Provider<Map<String, dynamic>>((ref) {
  final totalSavings = ref.watch(totalSavingsProvider);
  final totalExpenses = ref.watch(totalExpensesProvider);
  final balance = ref.watch(balanceProvider);
  final savings = ref.watch(savingsProvider);
  final expenses = ref.watch(expensesProvider);

  double savingsPercentage = totalSavings > 0
      ? (totalSavings / (totalSavings + totalExpenses)) * 100
      : 0;
  double expensesPercentage = totalExpenses > 0
      ? (totalExpenses / (totalSavings + totalExpenses)) * 100
      : 0;

  return {
    'balance': balance,
    'totalSavings': totalSavings,
    'totalExpenses': totalExpenses,
    'savingsPercentage': savingsPercentage,
    'expensesPercentage': expensesPercentage,
    'isPositive': balance >= 0,
    'transactionsCount': savings.length + expenses.length,
  };
});

// Monthly breakdown provider
final monthlyStatsProvider = Provider<List<Map<String, dynamic>>>((ref) {
  final savings = ref.watch(savingsProvider);
  final expenses = ref.watch(expensesProvider);

  Map<String, double> monthlySavings = {};
  Map<String, double> monthlyExpenses = {};
  Map<String, int> monthlyTransactionCount = {};

  for (var saving in savings) {
    final month =
        '${saving.date.year}-${saving.date.month.toString().padLeft(2, '0')}';
    monthlySavings[month] = (monthlySavings[month] ?? 0) + saving.amount;
    monthlyTransactionCount[month] = (monthlyTransactionCount[month] ?? 0) + 1;
  }

  for (var expense in expenses) {
    final month =
        '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}';
    monthlyExpenses[month] = (monthlyExpenses[month] ?? 0) + expense.amount;
    monthlyTransactionCount[month] = (monthlyTransactionCount[month] ?? 0) + 1;
  }

  final allMonths = {...monthlySavings.keys, ...monthlyExpenses.keys}.toList();
  allMonths.sort((a, b) => b.compareTo(a));

  return allMonths.take(6).map((month) {
    final yearMonth = month.split('-');
    final year = int.parse(yearMonth[0]);
    final monthNum = int.parse(yearMonth[1]);
    final monthName = DateTime(year, monthNum).monthName;

    final monthSavings = monthlySavings[month] ?? 0;
    final monthExpenses = monthlyExpenses[month] ?? 0;
    final monthBalance = monthSavings - monthExpenses;

    return {
      'month': month,
      'monthName': monthName,
      'savings': monthSavings,
      'expenses': monthExpenses,
      'balance': monthBalance,
      'transactionCount': monthlyTransactionCount[month] ?? 0,
      'isPositive': monthBalance >= 0,
    };
  }).toList();
});

// Extension for month names
extension DateTimeExtension on DateTime {
  String get monthName {
    const monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return monthNames[month - 1];
  }
}
