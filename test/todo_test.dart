import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list/providers/todo_provider.dart';

void main() {
  test('add, toggle and filter', () {
    final p = TodoProvider();
    expect(p.add('  '), false);
    p.add('Study Flutter');
    p.add('Gym');
    p.toggle(p.todos.last.id);
    expect(p.left, 1);
    p.setFilter(Filter.done);
    expect(p.todos.single.title, 'Study Flutter');
  });

  test('delete and undo', () {
    final p = TodoProvider();
    p.add('A');
    final (t, i) = p.remove(p.todos.first.id);
    expect(p.total, 0);
    p.undo(t, i);
    expect(p.total, 1);
  });
}
