import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'add_task_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _selectedDate = DateTime.now();

  // Dummy Data
  final List<Task> _taskList = [
    Task(
      id: '1',
      title: "Flutter Exam",
      note: "Finish the Todo App",
      date: DateFormat.yMd().format(DateTime.now()),
      startTime: "09:00 AM",
      colorIndex: 0,
    ),
    Task(
      id: '2',
      title: "Lunch Break",
      note: "Eat healthy",
      date: DateFormat.yMd().format(DateTime.now()),
      startTime: "01:00 PM",
      colorIndex: 1,
      isCompleted: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: _appBar(),
      body: Column(
        children: [
          _addTaskBar(),
          _addDateBar(),
          const SizedBox(height: 10),
          _showTasks(),
        ],
      ),
    );
  }

  // --- Widgets ---

  Expanded _showTasks() {
    return Expanded(
      child: _taskList.isEmpty
          ? Center(child: Text("No tasks found.", style: TextStyle(color: Colors.grey[500])))
          : ListView.builder(
              itemCount: _taskList.length,
              itemBuilder: (context, index) {
                return TaskTile(
                  task: _taskList[index],
                  onDelete: () {
                    setState(() {
                      _taskList.removeAt(index);
                    });
                  },
                  onTap: () {
                    setState(() {
                      _taskList[index].isCompleted = !_taskList[index].isCompleted;
                    });
                  },
                );
              },
            ),
    );
  }

  Container _addDateBar() {
    return Container(
      margin: const EdgeInsets.only(top: 20, left: 20),
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7, // Show next 7 days
        itemBuilder: (context, index) {
          final date = DateTime.now().add(Duration(days: index));
          final isSelected = date.day == _selectedDate.day;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = date;
              });
            },
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isSelected ? const Color(0xFF4e5ae8) : const Color(0xFF242935),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(DateFormat.E().format(date), style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 5),
                  Text(
                    date.day.toString(),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Container _addTaskBar() {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat.yMMMMd().format(DateTime.now()),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const Text(
                "Today",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
          GestureDetector(
            onTap: () async {
              final newTask = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddTaskPage()),
              );
              if (newTask != null) {
                setState(() {
                  _taskList.add(newTask);
                });
              }
            },
            child: Container(
              width: 120,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFF4e5ae8),
              ),
              alignment: Alignment.center,
              child: const Text(
                "+ Add Task",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: const Color(0xFF121212),
      leading: GestureDetector(
        onTap: () {},
        child: const Icon(Icons.nightlight_round, size: 20, color: Colors.white),
      ),
      actions: const [
        Icon(Icons.person, size: 20, color: Colors.white),
        SizedBox(width: 20),
      ],
    );
  }
}