/// ---------------------------------------------------------------
/// Task Model — Represents a single task in the app.
/// Keeps things simple with just the essential fields.
/// ---------------------------------------------------------------
class Task {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime dueDate;
  bool isCompleted;
  final String priority; // 'High', 'Medium', 'Low'

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.dueDate,
    this.isCompleted = false,
    this.priority = 'Medium',
  });
}
