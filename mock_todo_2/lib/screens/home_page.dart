import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/todo_service.dart';
import '../widgets/progress_header.dart';
import '../widgets/category_selector.dart';
// Import the new widgets
import '../widgets/task_card.dart';
import '../widgets/add_task_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Task> _allTasks = [];
  String _selectedCategory = "All";
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final tasks = await TodoService.loadTasks();
    setState(() => _allTasks = tasks);
  }

  Future<void> _saveData() async {
    await TodoService.saveTasks(_allTasks);
  }

  List<Task> get _filteredTasks {
    return _allTasks.where((task) {
      final matchesCategory =
          _selectedCategory == "All" || task.category == _selectedCategory;
      final matchesSearch = task.title.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addTask(Task task) {
    setState(() => _allTasks.add(task));
    _saveData();
  }

  void _toggleTask(String id) {
    setState(() {
      final task = _allTasks.firstWhere((t) => t.id == id);
      task.isDone = !task.isDone;
    });
    _saveData();
  }

  void _deleteTask(String id) {
    final index = _allTasks.indexWhere((t) => t.id == id);
    final deleted = _allTasks[index];

    setState(() => _allTasks.removeAt(index));
    _saveData();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Deleted '${deleted.title}'"),
        action: SnackBarAction(
          label: "UNDO",
          onPressed: () {
            setState(() => _allTasks.insert(index, deleted));
            _saveData();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasksToShow = _filteredTasks;
    final doneCount = _allTasks.where((t) => t.isDone).length;

    return Scaffold(
      backgroundColor: Colors.grey[50], // Light Background
      appBar: AppBar(
        title: const Text(
          "Pro Tasks",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search tasks...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white, // Explicitly White
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
            const SizedBox(height: 20),

            // Progress Header
            ProgressHeader(total: _allTasks.length, done: doneCount),
            const SizedBox(height: 20),

            // Category Selector
            CategorySelector(
              selectedCategory: _selectedCategory,
              onSelected: (cat) => setState(() => _selectedCategory = cat),
            ),
            const SizedBox(height: 10),

            // Task List
            Expanded(
              child: tasksToShow.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inbox, size: 80, color: Colors.grey[300]),
                          Text(
                            "No tasks found",
                            style: TextStyle(color: Colors.grey[400]),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: tasksToShow.length,
                      itemBuilder: (context, index) {
                        return TaskCard(
                          task: tasksToShow[index],
                          onToggle: () => _toggleTask(tasksToShow[index].id),
                          onDelete: () => _deleteTask(tasksToShow[index].id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddTaskDialog(onAdd: _addTask),
          );
        },
      ),
    );
  }
}
