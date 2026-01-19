import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';
import '../widgets/input_field.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  
  // Default values
  String _startTime = DateFormat("hh:mm a").format(DateTime.now()).toString();
  int _selectedColor = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF121212),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
        ),
        actions: const [
           Icon(Icons.person, size: 20, color: Colors.white),
           SizedBox(width: 20),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add Task",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              MyInputField(title: "Title", hintText: "Enter title here", controller: _titleController),
              MyInputField(title: "Note", hintText: "Enter note here", controller: _noteController),
              MyInputField(
                title: "Start Time",
                hintText: _startTime,
                widget: IconButton(
                  icon: const Icon(Icons.access_time_rounded, color: Colors.grey),
                  onPressed: () => _getTimeFromUser(),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _colorPalette(),
                  _createButton(),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  // --- Logic Helpers ---

  GestureDetector _createButton() {
    return GestureDetector(
      onTap: _validateData,
      child: Container(
        width: 120,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xFF4e5ae8),
        ),
        alignment: Alignment.center,
        child: const Text(
          "Create Task",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Column _colorPalette() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Color", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 8.0),
        Wrap(
          children: List<Widget>.generate(3, (int index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedColor = index;
                });
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: index == 0 ? const Color(0xFF4e5ae8) : index == 1 ? const Color(0xFFff4667) : const Color(0xFFFFB746),
                  child: _selectedColor == index ? const Icon(Icons.done, color: Colors.white, size: 16) : null,
                ),
              ),
            );
          }),
        )
      ],
    );
  }

  Future<void> _getTimeFromUser() async {
    var pickedTime = await showTimePicker(
      initialEntryMode: TimePickerEntryMode.input,
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _startTime = pickedTime.format(context);
      });
    }
  }

  void _validateData() {
    if (_titleController.text.isNotEmpty && _noteController.text.isNotEmpty) {
      // Create new task and send back
      final newTask = Task(
        id: DateTime.now().toString(),
        title: _titleController.text,
        note: _noteController.text,
        date: DateFormat.yMd().format(DateTime.now()),
        startTime: _startTime,
        colorIndex: _selectedColor,
      );
      Navigator.pop(context, newTask);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Required title and note!"),
        backgroundColor: Colors.red,
      ));
    }
  }
}