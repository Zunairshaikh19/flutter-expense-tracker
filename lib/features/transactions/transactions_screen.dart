import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/formatters.dart';
import '../../data/category.dart';
import '../../data/expense.dart';
import '../../state/expense_store.dart';
import '../../widgets/expense_tile.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  ExpenseCategory? _filter;

  void _delete(BuildContext context, Expense expense) {
    final store = context.read<ExpenseStore>();
    final index = store.remove(expense.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('"${expense.title}" deleted'),
          action: SnackBarAction(label: 'Undo', onPressed: () => store.restore(expense, index)),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ExpenseStore>();
    final items = store.filtered(_filter);

    // Group by day for section headers.
    final groups = <String, List<Expense>>{};
    for (final e in items) {
      groups.putIfAbsent(formatDay(e.date), () => []).add(e);
    }

    return CustomScrollView(
      slivers: [
        const SliverAppBar.large(title: Text('Transactions')),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _chip('All', _filter == null, () => setState(() => _filter = null)),
                for (final c in ExpenseCategory.values)
                  _chip(c.label, _filter == c, () => setState(() => _filter = c), icon: c.icon),
              ],
            ),
          ),
        ),
        if (items.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('Nothing here yet')),
          ),
        for (final entry in groups.entries) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 6),
              child: Text(entry.key, style: Theme.of(context).textTheme.labelLarge),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: SliverList.builder(
              itemCount: entry.value.length,
              itemBuilder: (context, i) {
                final e = entry.value[i];
                return DismissibleExpenseTile(expense: e, onDelete: () => _delete(context, e));
              },
            ),
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        avatar: icon == null ? null : Icon(icon, size: 18),
        selected: selected,
        showCheckmark: false,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
