// lib/providers/expenses_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction.dart';
import '../models/category.dart';
import '../repositories/transaction_repository.dart';
import 'savings_provider.dart';

class ExpensesNotifier extends StateNotifier<List<Transaction>> {
  final TransactionRepository _repository;

  ExpensesNotifier(this._repository) : super([]) {
    _loadExpenses();
  }

  Future<void> _loadExpenses() async {
    final savedExpenses = await _repository.loadExpenses();
    state = savedExpenses..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> _saveToStorage() async {
    await _repository.saveExpenses(state);
  }

  Future<void> addExpense(Transaction expense) async {
    if (expense.type != 'expense') return;

    // Create NEW list to trigger state change
    final newList = [expense, ...state];
    newList.sort((a, b) => b.date.compareTo(a.date));

    // Update state
    state = newList;

    // Save to storage
    await _saveToStorage();

    print(
        "✅ Added expense: \$${expense.amount}. Total expenses now: \$${totalExpenses}");
  }

  Future<void> deleteExpense(String id) async {
    state = state.where((expense) => expense.id != id).toList();
    await _saveToStorage();
  }

  Future<void> clearAll() async {
    state = [];
    await _repository.saveExpenses([]);
  }

  double get totalExpenses {
    return state.fold(0.0, (sum, expense) => sum + expense.amount);
  }
}

final expensesProvider =
    StateNotifierProvider<ExpensesNotifier, List<Transaction>>((ref) {
  final repository = ref.watch(repositoryProvider);
  return ExpensesNotifier(repository);
});

// IMPORTANT: This provider MUST watch expensesProvider
final totalExpensesProvider = Provider<double>((ref) {
  final expenses = ref.watch(expensesProvider);
  final total = expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  print(
      "📊 totalExpensesProvider recalculated: \$$total (${expenses.length} items)");
  return total;
});

final expenseCategoriesProvider = Provider<List<Category>>((ref) {
  return Category.expenseCategories;
});
