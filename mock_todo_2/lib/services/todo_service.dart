import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TodoService {
  static const String _key = 'todo_list';

  // Save the list of tasks to local storage
  static Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    // Convert list of objects to list of JSON strings
    final String data = jsonEncode(tasks.map((t) => t.toMap()).toList());
    await prefs.setString(_key, data);
  }

  // Load tasks from local storage
  static Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_key);
    if (data == null) return [];
    
    final List<dynamic> decoded = jsonDecode(data);
    return decoded.map((e) => Task.fromMap(e)).toList();
  }
}