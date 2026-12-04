import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../data/expense.dart';
import 'category_avatar.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CategoryAvatar(category: expense.category),
      title: Text(expense.title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text('${expense.category.label} • ${formatDay(expense.date)}'),
      trailing: Text(
        '- ${formatMoney(expense.amount)}',
        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// Swipe left to delete, with an Undo snackbar.
class DismissibleExpenseTile extends StatelessWidget {
  const DismissibleExpenseTile({super.key, required this.expense, required this.onDelete});

  final Expense expense;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Delete', style: TextStyle(color: scheme.onErrorContainer)),
            const SizedBox(width: 8),
            Icon(Icons.delete_outline_rounded, color: scheme.onErrorContainer),
          ],
        ),
      ),
      onDismissed: (_) => onDelete(),
      child: ExpenseTile(expense: expense),
    );
  }
}
