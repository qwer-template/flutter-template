/// TodoItem 领域模型
/// 与数据库实体分离，保持领域层纯净
class TodoItemModel {
  final int id;
  final String title;
  final bool completed;
  final DateTime createdAt;

  TodoItemModel({
    required this.id,
    required this.title,
    required this.completed,
    required this.createdAt,
  });

  TodoItemModel copyWith({
    int? id,
    String? title,
    bool? completed,
    DateTime? createdAt,
  }) {
    return TodoItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'TodoItemModel(id: $id, title: $title, completed: $completed)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TodoItemModel &&
        other.id == id &&
        other.title == title &&
        other.completed == completed &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        completed.hashCode ^
        createdAt.hashCode;
  }
}
