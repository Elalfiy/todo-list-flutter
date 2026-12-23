import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list/models/todo.dart';
import 'package:todo_list/providers/todo_provider.dart';
import 'package:todo_list/widgets/todo_tile.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  Future<void> showTaskDialog(BuildContext context, {Todo? todo}) async {
    final con = TextEditingController(text: todo?.title ?? '');
    final pro = context.read<TodoProvider>();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(todo == null ? 'New task' : 'Edit task'),
        content: TextField(
          controller: con,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'What do you want to do?'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final ok = todo == null ? pro.add(con.text) : pro.edit(todo.id, con.text);
              if (ok) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pro = context.watch<TodoProvider>();
    final list = pro.todos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          if (pro.total > pro.left)
            TextButton(
              onPressed: pro.clearDone,
              child: const Text('Clear done', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                for (final f in Filter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(f.name[0].toUpperCase() + f.name.substring(1)),
                      selected: pro.filter == f,
                      onSelected: (_) => pro.setFilter(f),
                    ),
                  ),
                const Spacer(),
                Text('${pro.left} left'),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No tasks here', style: TextStyle(color: Colors.grey, fontSize: 16)))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) => TodoTile(
                      todo: list[i],
                      onEdit: () => showTaskDialog(context, todo: list[i]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showTaskDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add task'),
      ),
    );
  }
}
