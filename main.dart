import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: TodoPage()));

class Todo {
  final String title;
  bool done;

  Todo(this.title, {this.done = false});
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> todos = [];
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void add() {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      todos.add(Todo(text));
    });
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = todos.where((t) => !t.done).length;

    return Scaffold(
      appBar: AppBar(title: Text('To-Do ($remaining left)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted: (_) => add(),
                    decoration: const InputDecoration(
                      hintText: 'New task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: add,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: todos.isEmpty
                ? const Center(child: Text('Nothing to do. Add a task!'))
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, i) {
                      final todo = todos[i];
                      return Dismissible(
                        key: ObjectKey(todo),
                        onDismissed: (_) {
                          setState(() {
                            todos.remove(todo);
                          });
                        },
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: CheckboxListTile(
                          title: Text(
                            todo.title,
                            style: TextStyle(
                              decoration: todo.done
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          value: todo.done,
                          onChanged: (v) {
                            setState(() {
                              todo.done = v ?? false;
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
