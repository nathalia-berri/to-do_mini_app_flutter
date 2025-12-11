import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  // Lista com 10 tarefas pré-definidas + temporárias
  List<Task> tasks = [
    Task(id: '1', title: 'Estudar Flutter'),
    Task(id: '2', title: 'Fazer exercícios de Dart'),
    Task(id: '3', title: 'Ler documentação do Widget'),
    Task(id: '4', title: 'Criar primeiro app simples'),
    Task(id: '5', title: 'Testar no simulador Android'),
    Task(id: '6', title: 'Aprender Stateless vs Stateful'),
    Task(id: '7', title: 'Estudar ListView.builder'),
    Task(id: '8', title: 'Implementar Checkbox'),
    Task(id: '9', title: 'Fazer backup do projeto'),
    Task(id: '10', title: 'Preparar apresentação'),
  ];

  // Controlador do campo de texto
  final TextEditingController _controller = TextEditingController();

  // Adicionar nova tarefa temporária
  void _addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        tasks.add(Task(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _controller.text.trim(),
          isTemporary: true,
        ));
        _controller.clear();
      });
    }
  }

  // Remover tarefa temporária
  void _removeTask(String taskId) {
    setState(() {
      tasks.removeWhere((task) => task.id == taskId);
    });
  }

  // Marcar/desmarcar tarefa
  void _toggleTask(Task task) {
    setState(() {
      int index = tasks.indexOf(task);
      tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Campo para adicionar nova tarefa
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Digite uma nova tarefa...',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.add),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ),
          // Lista de tarefas
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.isCompleted,
                      onChanged: (value) => _toggleTask(task),
                      activeColor: Colors.green,
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isCompleted 
                            ? TextDecoration.lineThrough 
                            : null,
                        color: task.isCompleted ? Colors.grey : null,
                      ),
                    ),
                    trailing: task.isTemporary 
                        ? IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _removeTask(task.id),
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
