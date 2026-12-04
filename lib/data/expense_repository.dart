import 'category.dart';
import 'expense.dart';

/// Data source abstraction, so a real backend (Firebase, SQLite, REST)
/// can replace the mock without touching UI or state code.
abstract class ExpenseRepository {
  List<Expense> loadExpenses();
  Map<ExpenseCategory, double> loadBudgets();
}

/// In-memory mock data for the current month.
class MockExpenseRepository implements ExpenseRepository {
  MockExpenseRepository({DateTime? now}) : _now = now ?? DateTime.now();

  final DateTime _now;

  DateTime _daysAgo(int days, [int hour = 12]) =>
      DateTime(_now.year, _now.month, _now.day, hour).subtract(Duration(days: days));

  @override
  List<Expense> loadExpenses() {
    final seed = <(String, double, ExpenseCategory, int)>[
      ('Lunch at Kolachi', 2400, ExpenseCategory.food, 0),
      ('Careem ride', 650, ExpenseCategory.transport, 0),
      ('Netflix', 1100, ExpenseCategory.entertainment, 1),
      ('Groceries - Imtiaz', 5800, ExpenseCategory.food, 1),
      ('Electricity bill', 8200, ExpenseCategory.bills, 2),
      ('Petrol', 4500, ExpenseCategory.transport, 3),
      ('Sneakers', 9500, ExpenseCategory.shopping, 4),
      ('Pharmacy', 1350, ExpenseCategory.health, 5),
      ('Coffee', 750, ExpenseCategory.food, 5),
      ('Internet bill', 3500, ExpenseCategory.bills, 6),
      ('Cinema tickets', 2200, ExpenseCategory.entertainment, 7),
      ('Gym membership', 4000, ExpenseCategory.health, 8),
      ('Daraz order', 3200, ExpenseCategory.shopping, 9),
      ('Dinner with friends', 4600, ExpenseCategory.food, 10),
      ('Metro bus card', 500, ExpenseCategory.transport, 11),
    ];
    return [
      for (var i = 0; i < seed.length; i++)
        Expense(
          id: 'mock-$i',
          title: seed[i].$1,
          amount: seed[i].$2,
          category: seed[i].$3,
          date: _daysAgo(seed[i].$4, 20 - i % 10),
        ),
    ];
  }

  @override
  Map<ExpenseCategory, double> loadBudgets() => {
    ExpenseCategory.food: 15000,
    ExpenseCategory.transport: 8000,
    ExpenseCategory.shopping: 10000,
    ExpenseCategory.bills: 12000,
    ExpenseCategory.entertainment: 4000,
    ExpenseCategory.health: 7000,
  };
}
