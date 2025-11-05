import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../app_database.dart';

/// TodoItem DAO (Data Access Object)
/// 类似 Kotlin 的 SearchHistoryDao
@lazySingleton
class TodoItemDao {
  final AppDatabase _db;

  TodoItemDao(this._db);

  /// 监听所有待办事项（返回 Stream，类似 Kotlin 的 Flow）
  /// 类似 SQLDelight 的 observeGetAll
  Stream<List<TodoItem>> watchAll() {
    return (_db.select(_db.todoItems)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  /// 获取所有待办事项（一次性查询）
  /// 类似 SQLDelight 的 getAll
  Future<List<TodoItem>> getAll() {
    return (_db.select(_db.todoItems)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  /// 根据 ID 获取待办事项
  Future<TodoItem?> getById(int id) {
    return (_db.select(_db.todoItems)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// 监听单个待办事项
  Stream<TodoItem?> watchById(int id) {
    return (_db.select(_db.todoItems)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  /// 插入待办事项
  /// 类似 SQLDelight 的 insert
  Future<int> insert(TodoItemsCompanion item) {
    return _db.into(_db.todoItems).insert(item);
  }

  /// 更新待办事项
  /// 类似 SQLDelight 的 update
  Future<bool> update(TodoItem item) {
    return _db.update(_db.todoItems).replace(item);
  }

  /// 删除待办事项
  /// 类似 SQLDelight 的 delete
  Future<int> delete(TodoItem item) {
    return _db.delete(_db.todoItems).delete(item);
  }

  /// 根据 ID 删除
  /// 类似 SQLDelight 的 deleteById
  Future<int> deleteById(int id) {
    return (_db.delete(_db.todoItems)..where((t) => t.id.equals(id))).go();
  }

  /// 删除所有待办事项
  /// 类似 SQLDelight 的 deleteAll
  Future<int> deleteAll() {
    return _db.delete(_db.todoItems).go();
  }

  /// 切换完成状态
  Future<bool> toggleCompleted(int id, bool completed) async {
    final item = await getById(id);
    if (item == null) return false;

    return update(item.copyWith(completed: completed));
  }

  /// 获取已完成的待办事项
  Future<List<TodoItem>> getCompleted() {
    return (_db.select(_db.todoItems)
          ..where((t) => t.completed.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  /// 获取未完成的待办事项
  Future<List<TodoItem>> getActive() {
    return (_db.select(_db.todoItems)
          ..where((t) => t.completed.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  /// 监听未完成的待办事项
  Stream<List<TodoItem>> watchActive() {
    return (_db.select(_db.todoItems)
          ..where((t) => t.completed.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }
}
