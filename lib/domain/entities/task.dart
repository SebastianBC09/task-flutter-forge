/// Entidad del dominio para representar una tarea
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.ownerId,
    this.description,
    this.isCompleted = false,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final String ownerId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    String? ownerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      ownerId: ownerId ?? this.ownerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'Task(id: $id, title: $title, isCompleted: $isCompleted)';
}


