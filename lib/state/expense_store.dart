import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../data/category.dart';
import '../data/expense.dart';
import '../data/expense_repository.dart';

/// App state: expenses, budgets and derived totals.
class ExpenseStore extends ChangeNotifier {
  ExpenseStore(ExpenseRepository repository)
    : _expenses = repository.loadExpenses(),
      _budgets = repository.loadBudgets();

  final List<Expense> _expenses;
  final Map<ExpenseCategory, double> _budgets;
  static const _uuid = Uuid();

  List<Expense> get expenses =>
      List.unmodifiable([..._expenses]..sort((a, b) => b.date.compareTo(a.date)));

  Map<ExpenseCategory, double> get budgets => Map.unmodifiable(_budgets);

  double get totalSpent => _expenses.fold(0, (sum, e) => sum + e.amount);

  double get totalBudget => _budgets.values.fold(0, (sum, b) => sum + b);

  /// Spending per category, largest first, empty categories omitted.
  Map<ExpenseCategory, double> get spentByCategory {
    final totals = <ExpenseCategory, double>{};
    for (final e in _expenses) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }
    final entries = totals.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return Map.fromEntries(entries);
  }

  double spentIn(ExpenseCategory category) => spentByCategory[category] ?? 0;

  List<Expense> filtered(ExpenseCategory? category) =>
      category == null ? expenses : expenses.where((e) => e.category == category).toList();

  void add({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
    String? note,
  }) {
    _expenses.add(
      Expense(
        id: _uuid.v4(),
        title: title,
        amount: amount,
        category: category,
        date: date,
        note: note,
      ),
    );
    notifyListeners();
  }

  /// Removes an expense and returns its index so it can be restored (undo).
  int remove(String id) {
    final index = _expenses.indexWhere((e) => e.id == id);
    if (index != -1) {
      _expenses.removeAt(index);
      notifyListeners();
    }
    return index;
  }

  void restore(Expense expense, int index) {
    _expenses.insert(index.clamp(0, _expenses.length), expense);
    notifyListeners();
  }

  void setBudget(ExpenseCategory category, double amount) {
    _budgets[category] = amount;
    notifyListeners();
  }
}
