class Task {
  Task({required this.id, required this.text, required this.isDone});

  final int id;
  final String text;
  final bool isDone;

  get onToggle => null;

  get onDelete => null;

  get onEdit => null;
}
