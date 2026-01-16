// lib/models/category.dart
class Category {
  final String id;
  final String name;
  final String icon;
  final String type; // 'saving' or 'expense'

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.type,
  });

  static List<Category> savingCategories = [
    Category(id: '1', name: 'Salary', icon: '💼', type: 'saving'),
    Category(id: '2', name: 'Investment', icon: '📈', type: 'saving'),
    Category(id: '3', name: 'Gift', icon: '🎁', type: 'saving'),
    Category(id: '4', name: 'Bonus', icon: '💰', type: 'saving'),
    Category(id: '5', name: 'Refund', icon: '↪️', type: 'saving'),
  ];

  static List<Category> expenseCategories = [
    Category(id: '6', name: 'Food', icon: '🍕', type: 'expense'),
    Category(id: '7', name: 'Transport', icon: '🚗', type: 'expense'),
    Category(id: '8', name: 'Shopping', icon: '🛍️', type: 'expense'),
    Category(id: '9', name: 'Bills', icon: '📱', type: 'expense'),
    Category(id: '10', name: 'Entertainment', icon: '🎬', type: 'expense'),
    Category(id: '11', name: 'Healthcare', icon: '🏥', type: 'expense'),
    Category(id: '12', name: 'Education', icon: '📚', type: 'expense'),
  ];

  static List<Category> get allCategories =>
      [...savingCategories, ...expenseCategories];
}
