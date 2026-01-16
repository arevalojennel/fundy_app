// lib/repositories/transaction_repository.dart
import '../models/transaction.dart';
import 'storage_repository.dart';

class TransactionRepository {
  static const String _savingsKey = 'savings_transactions';
  static const String _expensesKey = 'expenses_transactions';

  final StorageRepository storage;

  TransactionRepository(this.storage);

  // SAVE operations
  Future<bool> saveSavings(List<Transaction> savings) async {
    final jsonList = savings.map((s) => s.toJson()).toList();
    return await storage.saveJsonList(_savingsKey, jsonList);
  }

  Future<bool> saveExpenses(List<Transaction> expenses) async {
    final jsonList = expenses.map((e) => e.toJson()).toList();
    return await storage.saveJsonList(_expensesKey, jsonList);
  }

  // LOAD operations
  Future<List<Transaction>> loadSavings() async {
    final jsonList = storage.getJsonList(_savingsKey);
    if (jsonList == null) return [];

    return jsonList
        .map((json) => Transaction.fromJson(json))
        .where((transaction) => transaction.type == 'saving')
        .toList();
  }

  Future<List<Transaction>> loadExpenses() async {
    final jsonList = storage.getJsonList(_expensesKey);
    if (jsonList == null) return [];

    return jsonList
        .map((json) => Transaction.fromJson(json))
        .where((transaction) => transaction.type == 'expense')
        .toList();
  }
}
