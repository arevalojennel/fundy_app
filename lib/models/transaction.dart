// lib/models/transaction.dart
import 'package:intl/intl.dart';

class Transaction {
  final String id;
  final String title;
  final String description;
  final double amount;
  final DateTime date;
  final String category;
  final String type; // 'saving' or 'expense'
  final DateTime createdAt;
  final DateTime? updatedAt;

  Transaction({
    String? id,
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
    required this.category,
    required this.type,
    DateTime? createdAt,
    this.updatedAt,
  })  : id = id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        createdAt = createdAt ?? DateTime.now();

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
      type: json['type'] as String,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category,
      'type': type,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Transaction copyWith({
    String? title,
    String? description,
    double? amount,
    DateTime? date,
    String? category,
    String? type,
  }) {
    return Transaction(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      type: type ?? this.type,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  String get formattedDate => DateFormat('MMM dd, yyyy').format(date);
  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';
  bool get isSaving => type == 'saving';
  bool get isExpense => type == 'expense';
}
