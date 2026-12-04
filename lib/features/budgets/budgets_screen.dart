import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/formatters.dart';
import '../../data/category.dart';
import '../../state/expense_store.dart';
import '../../widgets/budget_progress.dart';

class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  Future<void> _editBudget(BuildContext context, ExpenseCategory category, double current) async {
    final controller = TextEditingController(text: current.toStringAsFixed(0));
    final store = context.read<ExpenseStore>();
    final value = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${category.label} budget'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(prefixText: 'Rs '),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context, double.tryParse(controller.text)),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (value != null) store.setBudget(category, value);
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ExpenseStore>();
    final theme = Theme.of(context);
    final left = store.totalBudget - store.totalSpent;

    return CustomScrollView(
      slivers: [
        const SliverAppBar.large(title: Text('Monthly budgets')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
          sliver: SliverList.list(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      _stat(theme, 'Budget', formatMoney(store.totalBudget)),
                      _stat(theme, 'Spent', formatMoney(store.totalSpent)),
                      _stat(
                        theme,
                        left >= 0 ? 'Left' : 'Over',
                        formatMoney(left.abs()),
                        color: left >= 0 ? null : theme.colorScheme.error,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    children: [
                      for (final c in ExpenseCategory.values)
                        BudgetProgress(
                          category: c,
                          spent: store.spentIn(c),
                          budget: store.budgets[c] ?? 0,
                          onTap: () => _editBudget(context, c, store.budgets[c] ?? 0),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Tap a category to change its budget.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stat(ThemeData theme, String label, String value, {Color? color}) {
    return Expanded(
      child: Column(
        children: [
          Text(label, style: theme.textTheme.labelMedium),
          const SizedBox(height: 4),
          FittedBox(
            child: Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
