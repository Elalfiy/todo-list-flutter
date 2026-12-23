class Todo {
  final int id;
  String title;
  bool done;
  final DateTime createdAt;

  Todo({required this.id, required this.title, this.done = false, DateTime? createdAt})
      : createdAt = createdAt ?? DateTime.now();
}
