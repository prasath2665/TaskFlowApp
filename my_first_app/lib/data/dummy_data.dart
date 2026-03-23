import '../models/task_model.dart';

/// ---------------------------------------------------------------
/// Dummy Data — 15 sample tasks so the app feels alive immediately.
/// Covers every category, priority level, and completion state.
/// ---------------------------------------------------------------
List<Task> getDummyTasks() {
  final now = DateTime.now();

  return [
    // ── Work ────────────────────────────────────────────────────
    Task(
      id: '1',
      title: 'Prepare quarterly report',
      description:
          'Compile sales data, generate charts, and write the executive '
          'summary for Q1 2026. Include year-over-year comparisons and '
          'highlight top-performing regions.',
      category: 'Work',
      dueDate: now.add(const Duration(days: 2)),
      priority: 'High',
    ),
    Task(
      id: '2',
      title: 'Team stand-up meeting',
      description:
          'Daily 15-minute sync with the engineering team. Discuss '
          'blockers, progress on sprint tasks, and any dependency updates.',
      category: 'Work',
      dueDate: now.add(const Duration(days: 0)),
      priority: 'Medium',
      isCompleted: true,
    ),
    Task(
      id: '3',
      title: 'Code review — Auth module',
      description:
          'Review pull request #247 for the authentication module. '
          'Check token refresh logic, error handling, and unit test coverage.',
      category: 'Work',
      dueDate: now.add(const Duration(days: 1)),
      priority: 'High',
    ),
    Task(
      id: '4',
      title: 'Update project documentation',
      description:
          'Refresh the README, API docs, and onboarding guide to reflect '
          'the new microservices architecture changes.',
      category: 'Work',
      dueDate: now.add(const Duration(days: 5)),
      priority: 'Low',
    ),

    // ── Personal ────────────────────────────────────────────────
    Task(
      id: '5',
      title: 'Grocery shopping',
      description:
          'Buy vegetables, fruits, milk, eggs, bread, and snacks for the '
          'week. Check pantry for low-stock items before leaving.',
      category: 'Personal',
      dueDate: now.add(const Duration(days: 1)),
      priority: 'Medium',
    ),
    Task(
      id: '6',
      title: 'Clean and organize desk',
      description:
          'Sort papers, file documents, clean monitor and keyboard, '
          'organize cables, and throw away unnecessary items.',
      category: 'Personal',
      dueDate: now.add(const Duration(days: 3)),
      priority: 'Low',
      isCompleted: true,
    ),

    // ── Health ──────────────────────────────────────────────────
    Task(
      id: '7',
      title: 'Morning jog — 5 km',
      description:
          'Run 5 km around the park. Warm up with stretches for 5 minutes, '
          'maintain a pace of 6:00 min/km, and cool down with walking.',
      category: 'Health',
      dueDate: now.add(const Duration(days: 0)),
      priority: 'High',
      isCompleted: true,
    ),
    Task(
      id: '8',
      title: 'Book dentist appointment',
      description:
          'Schedule a routine dental checkup and cleaning. Preferred times: '
          'weekday mornings. Ask about teeth whitening options.',
      category: 'Health',
      dueDate: now.add(const Duration(days: 4)),
      priority: 'Medium',
    ),
    Task(
      id: '9',
      title: 'Meal prep for the week',
      description:
          'Prepare lunch boxes for Mon–Fri. Include grilled chicken, '
          'brown rice, steamed broccoli, and mixed salad.',
      category: 'Health',
      dueDate: now.add(const Duration(days: 1)),
      priority: 'Medium',
    ),

    // ── Learning ────────────────────────────────────────────────
    Task(
      id: '10',
      title: 'Complete Flutter tutorial — Ch. 7',
      description:
          'Finish chapter 7 on state management. Practice with Provider '
          'and Riverpod examples. Build the sample counter app.',
      category: 'Learning',
      dueDate: now.add(const Duration(days: 3)),
      priority: 'High',
    ),
    Task(
      id: '11',
      title: 'Read "Clean Code" — 30 pages',
      description:
          'Continue reading "Clean Code" by Robert C. Martin. Focus on '
          'chapters about functions and error handling. Take notes.',
      category: 'Learning',
      dueDate: now.add(const Duration(days: 2)),
      priority: 'Low',
    ),

    // ── Finance ─────────────────────────────────────────────────
    Task(
      id: '12',
      title: 'Pay electricity bill',
      description:
          'Due amount: ₹2,450. Pay via net banking or UPI before the '
          'due date to avoid late fees. Keep receipt for records.',
      category: 'Finance',
      dueDate: now.add(const Duration(days: 2)),
      priority: 'High',
    ),
    Task(
      id: '13',
      title: 'Review monthly budget',
      description:
          'Analyze spending for February. Categorize expenses, compare '
          'with budget targets, and adjust savings plan for March.',
      category: 'Finance',
      dueDate: now.add(const Duration(days: 6)),
      priority: 'Medium',
      isCompleted: true,
    ),

    // ── Shopping ────────────────────────────────────────────────
    Task(
      id: '14',
      title: 'Order new headphones',
      description:
          'Research and order wireless noise-cancelling headphones. '
          'Budget: ₹5,000. Check reviews on Amazon and Flipkart.',
      category: 'Shopping',
      dueDate: now.add(const Duration(days: 4)),
      priority: 'Low',
    ),

    // ── Travel ──────────────────────────────────────────────────
    Task(
      id: '15',
      title: 'Plan weekend trip to Lonavala',
      description:
          'Book hotel for 2 nights, plan route via Mumbai–Pune Expressway, '
          'list places to visit (Tiger Point, Bhushi Dam, Rajmachi Fort).',
      category: 'Travel',
      dueDate: now.add(const Duration(days: 7)),
      priority: 'Medium',
    ),
  ];
}
