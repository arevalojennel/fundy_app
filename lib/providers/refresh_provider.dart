// lib/providers/refresh_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

// This provider will force a refresh when transactions change
final transactionRefreshProvider = StateProvider<int>((ref) => 0);

// Call this function after adding any transaction
void refreshTransactions(WidgetRef ref) {
  ref.read(transactionRefreshProvider.notifier).state++;
}
