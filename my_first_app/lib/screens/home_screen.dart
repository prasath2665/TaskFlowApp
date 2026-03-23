import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/dummy_data.dart';
import '../models/task_model.dart';
import '../theme/app_theme.dart';
import '../widgets/task_card.dart';
import '../widgets/custom_text_field.dart';

/// ---------------------------------------------------------------
/// HomeScreen — The main dashboard showing all tasks.
/// Features: category filter chips, task list, summary stats,
/// and a FAB to add new tasks (in-memory only).
/// ---------------------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // The master list of tasks (loaded from dummy data)
  late List<Task> _tasks;

  // The currently selected category filter
  String _selectedCategory = 'All';

  // User name loaded from SharedPreferences
  String _userName = 'User';

  // All available categories (derived from the tasks + 'All')
  final List<String> _categories = [
    'All',
    'Work',
    'Personal',
    'Health',
    'Learning',
    'Finance',
    'Shopping',
    'Travel',
  ];

  @override
  void initState() {
    super.initState();
    _tasks = getDummyTasks();
    _loadUserName();
  }

  /// Load saved user name from SharedPreferences
  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('userName') ?? 'User';
    });
  }

  /// Get filtered tasks based on selected category
  List<Task> get _filteredTasks {
    if (_selectedCategory == 'All') return _tasks;
    return _tasks.where((t) => t.category == _selectedCategory).toList();
  }

  /// Count of completed tasks
  int get _completedCount => _tasks.where((t) => t.isCompleted).length;

  /// Toggle completion status of a task
  void _toggleTask(int index, bool? value) {
    setState(() {
      _filteredTasks[index].isCompleted = value ?? false;
    });
  }

  /// Navigate to details screen with the selected task
  void _openDetails(Task task) {
    Navigator.pushNamed(context, '/details', arguments: task);
  }

  /// Show dialog to add a new task
  void _showAddTaskDialog() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String category = 'Work';
    String priority = 'Medium';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Icon(Icons.add_task, color: AppTheme.primaryColor),
              const SizedBox(width: 8),
              const Text('New Task'),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title field
                CustomTextField(
                  controller: titleCtrl,
                  labelText: 'Task Title',
                  prefixIcon: Icons.title,
                ),
                const SizedBox(height: 16),

                // Description field
                CustomTextField(
                  controller: descCtrl,
                  labelText: 'Description',
                  prefixIcon: Icons.description_outlined,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),

                // Category dropdown
                DropdownButtonFormField<String>(
                  value: category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: _categories
                      .where((c) => c != 'All')
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) =>
                      setDialogState(() => category = val ?? 'Work'),
                ),
                const SizedBox(height: 16),

                // Priority dropdown
                DropdownButtonFormField<String>(
                  value: priority,
                  decoration: const InputDecoration(
                    labelText: 'Priority',
                    prefixIcon: Icon(Icons.flag_outlined),
                  ),
                  items: ['High', 'Medium', 'Low']
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (val) =>
                      setDialogState(() => priority = val ?? 'Medium'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a task title'),
                      backgroundColor: AppTheme.errorColor,
                    ),
                  );
                  return;
                }

                // Add the new task to the list
                setState(() {
                  _tasks.insert(
                    0,
                    Task(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleCtrl.text.trim(),
                      description: descCtrl.text.trim().isNotEmpty
                          ? descCtrl.text.trim()
                          : 'No description provided.',
                      category: category,
                      dueDate: DateTime.now().add(const Duration(days: 1)),
                      priority: priority,
                    ),
                  );
                });

                Navigator.pop(ctx);

                // Show success snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 12),
                        Text('Task added successfully!'),
                      ],
                    ),
                    backgroundColor: AppTheme.successColor,
                  ),
                );
              },
              child: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── App Bar ─────────────────────────────────────────────────
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${_userName.split(' ').first} 👋',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            ),
            const Text('TaskFlow'),
          ],
        ),
        actions: [
          // Settings / Profile button
          IconButton(
            icon: const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ── Body ────────────────────────────────────────────────────
      body: Column(
        children: [
          // ── Summary Stats Bar ─────────────────────────────────
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withAlpha(60),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  Icons.list_alt_rounded,
                  '${_tasks.length}',
                  'Total',
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.white.withAlpha(60),
                ),
                _buildStatItem(
                  Icons.check_circle_outline,
                  '$_completedCount',
                  'Done',
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.white.withAlpha(60),
                ),
                _buildStatItem(
                  Icons.pending_actions,
                  '${_tasks.length - _completedCount}',
                  'Pending',
                ),
              ],
            ),
          ),

          // ── Category Filter Chips ─────────────────────────────
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedCategory = cat);
                    },
                    selectedColor: AppTheme.primaryColor.withAlpha(30),
                    checkmarkColor: AppTheme.primaryColor,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : Colors.grey.shade600,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : Colors.grey.shade300,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          // ── Task List ─────────────────────────────────────────
          Expanded(
            child: _filteredTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_rounded,
                            size: 64, color: Colors.grey.shade300),
                        const SizedBox(height: 16),
                        Text(
                          'No tasks in this category',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: _filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = _filteredTasks[index];
                      return TaskCard(
                        task: task,
                        onTap: () => _openDetails(task),
                        onCheckChanged: (val) => _toggleTask(index, val),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ── Floating Action Button ────────────────────────────────
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskDialog,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Task'),
      ),
    );
  }

  /// Helper widget for the stats bar
  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withAlpha(200),
          ),
        ),
      ],
    );
  }
}
