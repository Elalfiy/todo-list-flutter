import 'package:flutter/material.dart';
import 'package:todo_list/models/todo.dart';

enum Filter { all, active, done }

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];
  Filter filter = Filter.all;
  int _nextId = 1;

  List<Todo> get todos {
    switch (filter) {
      case Filter.active:
        return _todos.where((t) => !t.done).toList();
      case Filter.done:
        return _todos.where((t) => t.done).toList();
      case Filter.all:
        return List.unmodifiable(_todos);
    }
  }

  int get left => _todos.where((t) => !t.done).length;
  int get total => _todos.length;

  bool add(String title) {
    if (title.trim().isEmpty) return false;
    _todos.insert(0, Todo(id: _nextId++, title: title.trim()));
    notifyListeners();
    return true;
  }

  void toggle(int id) {
    final t = _todos.firstWhere((t) => t.id == id);
    t.done = !t.done;
    notifyListeners();
  }

  bool edit(int id, String title) {
    if (title.trim().isEmpty) return false;
    _todos.firstWhere((t) => t.id == id).title = title.trim();
    notifyListeners();
    return true;
  }

  // returns the deleted one so it can come back with undo
  (Todo, int) remove(int id) {
    final i = _todos.indexWhere((t) => t.id == id);
    final t = _todos.removeAt(i);
    notifyListeners();
    return (t, i);
  }

  void undo(Todo t, int index) {
    _todos.insert(index.clamp(0, _todos.length), t);
    notifyListeners();
  }

  void clearDone() {
    _todos.removeWhere((t) => t.done);
    notifyListeners();
  }

  void setFilter(Filter f) {
    filter = f;
    notifyListeners();
  }
}
