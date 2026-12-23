import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/models/todo.dart';
import 'package:todo_list/providers/todo_provider.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onEdit;

  const TodoTile({super.key, required this.todo, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final pro = context.read<TodoProvider>();

    return Dismissible(
      key: ValueKey(todo.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red.shade400,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        final (t, i) = pro.remove(todo.id);
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${t.title}" deleted'),
            action: SnackBarAction(label: 'Undo', onPressed: () => pro.undo(t, i)),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          leading: Checkbox(value: todo.done, onChanged: (_) => pro.toggle(todo.id)),
          title: Text(
            todo.title,
            style: TextStyle(
              decoration: todo.done ? TextDecoration.lineThrough : null,
              color: todo.done ? Colors.grey : null,
            ),
          ),
          trailing: IconButton(tooltip: 'Edit', icon: const Icon(Icons.edit_outlined), onPressed: onEdit),
        ),
      ),
    );
  }
}
