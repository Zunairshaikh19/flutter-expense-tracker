import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../data/category.dart';
import 'category_avatar.dart';

/// Animated progress bar for one category budget.
class BudgetProgress extends StatelessWidget {
  const BudgetProgress({
    super.key,
    required this.category,
    required this.spent,
    required this.budget,
    this.onTap,
  });

  final ExpenseCategory category;
  final double spent;
  final double budget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = budget <= 0 ? 0.0 : spent / budget;
    final over = ratio > 1;
    final barColor = over
        ? theme.colorScheme.error
        : ratio > 0.8
        ? const Color(0xFFF59E0B)
        : category.color;
    final remaining = budget - spent;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            CategoryAvatar(category: category, size: 40),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          category.label,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Text(
                        '${formatMoney(spent)} / ${formatMoney(budget)}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: ratio.clamp(0, 1)),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: value,
                        minHeight: 8,
                        color: barColor,
                        backgroundColor: barColor.withValues(alpha: 0.15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    over
                        ? 'Over budget by ${formatMoney(-remaining)}'
                        : '${formatMoney(remaining)} left',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: over ? theme.colorScheme.error : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
