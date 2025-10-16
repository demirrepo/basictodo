import 'package:flutter/material.dart';
import 'package:todoapp/models/Task.dart';
import 'package:google_fonts/google_fonts.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    Key? key,
    required this.task,
    required this.onDelete,
    required this.onToggle,
    required this.onEdit,
  }) : super(key: key);

  final Task task;
  final VoidCallback onDelete;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: ValueKey(task.id),
      margin: EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Checkbox(value: task.isDone, onChanged: (_) => onToggle()),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                task.text,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  decoration: task.isDone ? TextDecoration.lineThrough : null,
                  color: task.isDone ? Colors.grey : Colors.black,
                ),
              ),
            ),
            IconButton(
              onPressed: onEdit,
              icon: Icon(Icons.edit),
              tooltip: 'Edit',
            ),
            IconButton(
              onPressed: onDelete,
              style: IconButton.styleFrom(
                foregroundColor: const Color.fromARGB(255, 237, 45, 16),
              ),
              icon: Icon(Icons.delete_outline_outlined),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }
}
