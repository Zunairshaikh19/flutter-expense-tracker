import 'package:expense_tracker/app.dart';
import 'package:expense_tracker/data/category.dart';
import 'package:expense_tracker/data/expense_repository.dart';
import 'package:expense_tracker/state/expense_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

Widget _app(ExpenseStore store) =>
    ChangeNotifierProvider.value(value: store, child: const ExpenseTrackerApp());

void main() {
  group('ExpenseStore', () {
    test('totals and category breakdown', () {
      final store = ExpenseStore(MockExpenseRepository());
      final sum = store.spentByCategory.values.fold<double>(0, (a, b) => a + b);
      expect(sum, store.totalSpent);
      expect(store.spentByCategory.keys.first, ExpenseCategory.food);
    });

    test('remove and restore', () {
      final store = ExpenseStore(MockExpenseRepository());
      final first = store.expenses.first;
      final before = store.totalSpent;
      final index = store.remove(first.id);
      expect(store.totalSpent, before - first.amount);
      store.restore(first, index);
      expect(store.totalSpent, before);
    });
  });

  testWidgets('home shows balance and navigates to budgets', (tester) async {
    await tester.pumpWidget(_app(ExpenseStore(MockExpenseRepository())));
    await tester.pumpAndSettle();
    expect(find.textContaining('Spent in'), findsOneWidget);
    await tester.tap(find.text('Budgets'));
    await tester.pumpAndSettle();
    expect(find.text('Monthly budgets'), findsWidgets);
  });

  testWidgets('add expense via bottom sheet', (tester) async {
    final store = ExpenseStore(MockExpenseRepository());
    final count = store.expenses.length;
    await tester.pumpWidget(_app(store));
    await tester.tap(find.byKey(const Key('addExpenseFab')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('amountField')), '999');
    await tester.enterText(find.byKey(const Key('titleField')), 'Test item');
    await tester.tap(find.byKey(const Key('saveButton')));
    await tester.pumpAndSettle();
    expect(store.expenses.length, count + 1);
  });

  testWidgets('swipe to delete with undo', (tester) async {
    final store = ExpenseStore(MockExpenseRepository());
    final count = store.expenses.length;
    await tester.pumpWidget(_app(store));
    await tester.tap(find.text('Transactions').last);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Dismissible).first, const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(store.expenses.length, count - 1);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(store.expenses.length, count);
  });
}
