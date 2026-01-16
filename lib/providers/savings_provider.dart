// lib/providers/savings_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction.dart';
import '../models/category.dart';
import '../repositories/transaction_repository.dart';

class SavingsNotifier extends StateNotifier<List<Transaction>> {
  final TransactionRepository _repository;

  SavingsNotifier(this._repository) : super([]) {
    _loadSavings();
  }

  Future<void> _loadSavings() async {
    final savedSavings = await _repository.loadSavings();
    state = savedSavings..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> _saveToStorage() async {
    await _repository.saveSavings(state);
  }

  Future<void> addSaving(Transaction saving) async {
    if (saving.type != 'saving') return;

    // Create NEW list to trigger state change
    final newList = [saving, ...state];
    newList.sort((a, b) => b.date.compareTo(a.date));

    // Update state
    state = newList;

    // Save to storage
    await _saveToStorage();

    print(
        "✅ Added saving: \$${saving.amount}. Total savings now: \$${totalSavings}");
  }

  Future<void> deleteSaving(String id) async {
    state = state.where((saving) => saving.id != id).toList();
    await _saveToStorage();
  }

  Future<void> clearAll() async {
    state = [];
    await _repository.saveSavings([]);
  }

  double get totalSavings {
    return state.fold(0.0, (sum, saving) => sum + saving.amount);
  }
}

// Provider initialization
final repositoryProvider = Provider<TransactionRepository>((ref) {
  throw UnimplementedError('RepositoryProvider must be overridden');
});

final savingsProvider =
    StateNotifierProvider<SavingsNotifier, List<Transaction>>((ref) {
  final repository = ref.watch(repositoryProvider);
  return SavingsNotifier(repository);
});

// IMPORTANT: This provider MUST watch savingsProvider
final totalSavingsProvider = Provider<double>((ref) {
  final savings = ref.watch(savingsProvider);
  final total = savings.fold(0.0, (sum, saving) => sum + saving.amount);
  print(
      "📊 totalSavingsProvider recalculated: \$$total (${savings.length} items)");
  return total;
});

final savingsCategoriesProvider = Provider<List<Category>>((ref) {
  return Category.savingCategories;
});
