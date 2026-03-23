import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../theme/app_theme.dart';

/// ---------------------------------------------------------------
/// TaskCard — Displays a single task as a styled card.
/// Shows title, category chip, due date, priority indicator,
/// and a completion checkbox. Tapping navigates to details.
/// ---------------------------------------------------------------
class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onCheckChanged;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onCheckChanged,
  });

  /// Returns the color for the priority dot
  Color _priorityColor() {
    switch (task.priority) {
      case 'High':
        return AppTheme.highPriority;
      case 'Medium':
        return AppTheme.mediumPriority;
      case 'Low':
        return AppTheme.lowPriority;
      default:
        return Colors.grey;
    }
  }

  /// Returns the icon for the task category
  IconData _categoryIcon() {
    switch (task.category) {
      case 'Work':
        return Icons.work_outline;
      case 'Personal':
        return Icons.person_outline;
      case 'Health':
        return Icons.favorite_outline;
      case 'Learning':
        return Icons.school_outlined;
      case 'Finance':
        return Icons.account_balance_wallet_outlined;
      case 'Shopping':
        return Icons.shopping_bag_outlined;
      case 'Travel':
        return Icons.flight_outlined;
      case 'Social':
        return Icons.people_outline;
      default:
        return Icons.task_alt;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Format the due date nicely
    final dueStr =
        '${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}';
    final isOverdue =
        task.dueDate.isBefore(DateTime.now()) && !task.isCompleted;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // ── Checkbox ──────────────────────────────────────
              Checkbox(
                value: task.isCompleted,
                onChanged: onCheckChanged,
                activeColor: AppTheme.successColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 8),

              // ── Task info ─────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title with strikethrough if completed
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.isCompleted
                            ? Colors.grey
                            : Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Category chip + due date row
                    Row(
                      children: [
                        // Category chip
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: (AppTheme.categoryColors[task.category] ??
                                    Colors.grey)
                                .withAlpha(25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _categoryIcon(),
                                size: 14,
                                color:
                                    AppTheme.categoryColors[task.category] ??
                                        Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                task.category,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme
                                          .categoryColors[task.category] ??
                                      Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),

                        // Due date
                        Icon(
                          Icons.schedule,
                          size: 14,
                          color: isOverdue ? AppTheme.errorColor : Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          dueStr,
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                isOverdue ? AppTheme.errorColor : Colors.grey,
                            fontWeight: isOverdue
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Priority dot ──────────────────────────────────
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: _priorityColor(),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _priorityColor().withAlpha(100),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
