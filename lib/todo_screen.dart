import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todoapp/models/Task.dart';
import 'package:todoapp/task_item.dart';

class TodoScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _controller = TextEditingController();

  List<Task> tasks = [];

  Task? _recentlyDeleted;
  int? _recentlyDeletedIndex;

  @override
  void dispose() {
    _controller
        .dispose(); // Dispose of the controller when the widget is removed
    super.dispose();
  }

  void addTask() {
    String taskText = _controller.text.trim();

    if (taskText.isNotEmpty) {
      setState(() {
        Task task = Task(
          id: DateTime.now().millisecondsSinceEpoch,
          text: taskText,
          isDone: false,
        );

        tasks.add(task);

        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  flex: 8,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: TextField(
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      controller: _controller,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 14,
                        ),
                        labelText: "Task name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 28, 79, 175),
                            width: 2,
                          ),
                        ),
                        hintText: "Enter your task...",
                        hintStyle: TextStyle(
                          color: Colors.grey.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: IconButton(
                    iconSize: 40,
                    style: IconButton.styleFrom(
                      foregroundColor: Color.fromARGB(255, 28, 79, 175),
                    ),
                    onPressed: addTask,
                    icon: Icon(Icons.add_circle_outline_rounded),
                  ),
                ),
              ],
            ),
            SizedBox(height: 7),
            Divider(),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: tasks.length,
                itemBuilder: (BuildContext context, int index) {
                  final task = tasks[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 13),
                    child: TaskItem(
                      task: task,
                      onDelete: () => deleteTask(task.id, index),
                      onToggle: () => toggleTask(task.id, index),
                      onEdit: () => editTask(task.id),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  deleteTask(int id, int index) {
    _recentlyDeleted = tasks[index];
    _recentlyDeletedIndex = index;

    setState(() {
      tasks.removeAt(index);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Task has been removed!"),
        action: SnackBarAction(
          label: "Undo",
          onPressed: () {
            setState(() {
              if (_recentlyDeleted != null && _recentlyDeletedIndex != null) {
                tasks.insert(_recentlyDeletedIndex!, _recentlyDeleted!);
                _recentlyDeleted = null;
                _recentlyDeletedIndex = null;
              }
            });
          },
        ),
      ),
    );
  }

  toggleTask(int id, int index) {
    final old = tasks[index];
    final Task updatedTask = Task(id: old.id, text: old.text, isDone: true);

    setState(() {
      tasks[index] = updatedTask;
    });
  }

  editTask(int id) {
    final index = tasks.indexWhere((t) => t.id == id);

    final controller = TextEditingController(text: tasks[index].text);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Task'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: 'Enter new task name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newText = controller.text.trim();
                if (newText.isEmpty) return;

                final updatedTask = Task(
                  id: tasks[index].id,
                  text: newText,
                  isDone: tasks[index].isDone,
                );

                setState(() {
                  tasks[index] = updatedTask;
                });

                Navigator.of(context).pop(); // close dialog
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
