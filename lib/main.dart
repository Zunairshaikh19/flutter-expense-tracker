import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/expense_repository.dart';
import 'state/expense_store.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ExpenseStore(MockExpenseRepository()),
      child: const ExpenseTrackerApp(),
    ),
  );
}
