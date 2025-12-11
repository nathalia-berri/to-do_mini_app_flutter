class Task {
  final String id; // único para cada tarefa
  final String title;
  bool isCompleted;
  final bool isTemporary; // só temporárias podem ser removidas

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.isTemporary = false,
  });

  // Método para marcar/desmarcar
  void toggleCompleted() {
    isCompleted = !isCompleted;
  }

  // Método para cópia (imutável)
  Task copyWith({bool? isCompleted}) {
    return Task(
      id: id,
      title: title,
      isCompleted: isCompleted ?? this.isCompleted,
      isTemporary: isTemporary,
    );
  }
}
