import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/formatters.dart';
import '../../state/expense_store.dart';
import '../../widgets/expense_tile.dart';
import '../../widgets/spending_donut.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final store = context.watch<ExpenseStore>();
    final theme = Theme.of(context);
    final recent = store.expenses.take(5).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: const Text('Hello, Zunair 👋'),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
          sliver: SliverList.list(
            children: [
              _BalanceCard(spent: store.totalSpent, budget: store.totalBudget),
              const SizedBox(height: 16),
              if (store.spentByCategory.isNotEmpty)
                SpendingDonut(data: store.spentByCategory, total: store.totalSpent),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Text('Recent transactions', style: theme.textTheme.titleMedium)),
                  TextButton(onPressed: onSeeAll, child: const Text('See all')),
                ],
              ),
              Card(
                child: Column(
                  children: [
                    if (recent.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No expenses yet. Tap + to add one.'),
                      ),
                    for (final e in recent) ExpenseTile(expense: e),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.spent, required this.budget});

  final double spent;
  final double budget;

  @override
  Widget build(BuildContext context) {
    final ratio = budget == 0 ? 0.0 : (spent / budget).clamp(0.0, 1.0);
    const onCard = Colors.white;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4F46E5).withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Spent in ${formatMonth(DateTime.now())}',
            style: TextStyle(color: onCard.withValues(alpha: 0.8)),
          ),
          const SizedBox(height: 6),
          Text(
            formatMoney(spent),
            style: const TextStyle(color: onCard, fontSize: 34, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              color: onCard,
              backgroundColor: onCard.withValues(alpha: 0.25),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '${(ratio * 100).toStringAsFixed(0)}% of budget used',
                style: TextStyle(color: onCard.withValues(alpha: 0.85), fontSize: 12),
              ),
              const Spacer(),
              Text(
                'Budget ${formatMoney(budget)}',
                style: TextStyle(color: onCard.withValues(alpha: 0.85), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
