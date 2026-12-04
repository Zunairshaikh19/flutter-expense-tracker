import 'package:material_ui/material_ui.dart';

/// Spending categories with their colour and icon.
enum ExpenseCategory {
  food('Food & Dining', Icons.restaurant_rounded, Color(0xFFF97316)),
  transport('Transport', Icons.directions_car_rounded, Color(0xFF0EA5E9)),
  shopping('Shopping', Icons.shopping_bag_rounded, Color(0xFFEC4899)),
  bills('Bills & Utilities', Icons.receipt_long_rounded, Color(0xFF8B5CF6)),
  entertainment('Entertainment', Icons.movie_rounded, Color(0xFFEAB308)),
  health('Health', Icons.favorite_rounded, Color(0xFF22C55E));

  const ExpenseCategory(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}
