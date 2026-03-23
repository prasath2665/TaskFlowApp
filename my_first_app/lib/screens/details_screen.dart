import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../theme/app_theme.dart';

/// ---------------------------------------------------------------
/// DetailsScreen — Shows the full details of a single task.
/// Receives a Task object via route arguments.
/// Allows toggling the completion status.
/// ---------------------------------------------------------------
class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    // Retrieve the Task passed as a route argument
    final task = ModalRoute.of(context)!.settings.arguments as Task;

    // Format date
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final dueDateStr =
        '${task.dueDate.day} ${months[task.dueDate.month - 1]} ${task.dueDate.year}';

    return Scaffold(
      // ── App Bar ─────────────────────────────────────────────
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          // Delete button (shows confirmation dialog)
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text('Delete Task?'),
                  content: const Text(
                    'This action cannot be undone. Are you sure you want to '
                    'delete this task?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.errorColor,
                      ),
                      onPressed: () {
                        Navigator.pop(ctx); // close dialog
                        Navigator.pop(context); // go back to home
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Task deleted (demo only)'),
                            backgroundColor: AppTheme.errorColor,
                          ),
                        );
                      },
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),

      // ── Body ────────────────────────────────────────────────
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header with gradient ────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(50),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      task.category,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Task title
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Status + Priority row
                  Row(
                    children: [
                      _buildHeaderChip(
                        icon: task.isCompleted
                            ? Icons.check_circle
                            : Icons.pending,
                        label:
                            task.isCompleted ? 'Completed' : 'In Progress',
                      ),
                      const SizedBox(width: 12),
                      _buildHeaderChip(
                        icon: Icons.flag,
                        label: '${task.priority} Priority',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Details Section ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description
                  _buildSectionTitle('Description'),
                  const SizedBox(height: 8),
                  Text(
                    task.description,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Info cards row
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.calendar_today_outlined,
                          title: 'Due Date',
                          value: dueDateStr,
                          color: AppTheme.secondaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.flag_outlined,
                          title: 'Priority',
                          value: task.priority,
                          color: _priorityColor(task.priority),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.category_outlined,
                          title: 'Category',
                          value: task.category,
                          color: AppTheme.categoryColors[task.category] ??
                              Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.info_outline,
                          title: 'Status',
                          value:
                              task.isCompleted ? 'Completed' : 'Pending',
                          color: task.isCompleted
                              ? AppTheme.successColor
                              : AppTheme.accentColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // ── Toggle Completion Button ──────────────────
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          task.isCompleted = !task.isCompleted;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                Icon(
                                  task.isCompleted
                                      ? Icons.check_circle
                                      : Icons.undo,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  task.isCompleted
                                      ? 'Task marked as completed!'
                                      : 'Task marked as pending',
                                ),
                              ],
                            ),
                            backgroundColor: task.isCompleted
                                ? AppTheme.successColor
                                : AppTheme.accentColor,
                          ),
                        );
                      },
                      icon: Icon(
                        task.isCompleted
                            ? Icons.undo_rounded
                            : Icons.check_circle_outline,
                      ),
                      label: Text(
                        task.isCompleted
                            ? 'Mark as Pending'
                            : 'Mark as Completed',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: task.isCompleted
                            ? AppTheme.accentColor
                            : AppTheme.successColor,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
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

  /// Section title text
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.grey.shade800,
      ),
    );
  }

  /// A small info card showing an icon, title, and value
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withAlpha(15),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  /// Chip shown in the gradient header
  Widget _buildHeaderChip({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(40),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Returns the appropriate color for a priority level
  Color _priorityColor(String priority) {
    switch (priority) {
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
}
