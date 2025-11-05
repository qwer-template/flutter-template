import 'package:drift/drift.dart';

import '../../../domain/model/todo_item.dart';
import '../../source/local/database/app_database.dart';

/// TodoItem 数据映射器
/// 负责在数据库实体和领域模型之间转换
class TodoMapper {
  /// 将数据库实体转换为领域模型
  static TodoItemModel toDomain(TodoItem entity) {
    return TodoItemModel(
      id: entity.id,
      title: entity.title,
      completed: entity.completed,
      createdAt: entity.createdAt,
    );
  }

  /// 将领域模型转换为数据库实体
  static TodoItem toEntity(TodoItemModel model) {
    return TodoItem(
      id: model.id,
      title: model.title,
      completed: model.completed,
      createdAt: model.createdAt,
    );
  }

  /// 创建新的 Companion 对象（用于插入）
  static TodoItemsCompanion toCompanion({
    required String title,
    bool completed = false,
    DateTime? createdAt,
  }) {
    return TodoItemsCompanion.insert(
      title: title,
      completed: Value(completed),
      createdAt: createdAt ?? DateTime.now(),
    );
  }

  /// 批量转换数据库实体列表为领域模型列表
  static List<TodoItemModel> toDomainList(List<TodoItem> entities) {
    return entities.map((entity) => toDomain(entity)).toList();
  }
}
