import 'package:injectable/injectable.dart';

import '../../../domain/model/todo_item.dart';
import '../../../domain/repository/todo_repository.dart';
import '../../source/local/database/dao/todo_item_dao.dart';
import '../mapper/todo_mapper.dart';

/// TodoRepository 实现
/// 使用 DAO 操作数据库，使用 Mapper 转换数据
@LazySingleton(as: TodoRepository)
class TodoRepositoryImpl implements TodoRepository {
  final TodoItemDao _dao;

  TodoRepositoryImpl(this._dao);

  @override
  Stream<List<TodoItemModel>> watchAll() {
    return _dao.watchAll().map((entities) => TodoMapper.toDomainList(entities));
  }

  @override
  Future<List<TodoItemModel>> getAll() async {
    final entities = await _dao.getAll();
    return TodoMapper.toDomainList(entities);
  }

  @override
  Future<TodoItemModel?> getById(int id) async {
    final entity = await _dao.getById(id);
    if (entity == null) return null;
    return TodoMapper.toDomain(entity);
  }

  @override
  Future<int> create(String title) async {
    final companion = TodoMapper.toCompanion(title: title);
    return await _dao.insert(companion);
  }

  @override
  Future<bool> update(TodoItemModel item) async {
    final entity = TodoMapper.toEntity(item);
    return await _dao.update(entity);
  }

  @override
  Future<bool> delete(int id) async {
    final count = await _dao.deleteById(id);
    return count > 0;
  }

  @override
  Future<void> deleteAll() async {
    await _dao.deleteAll();
  }

  @override
  Future<bool> toggleCompleted(int id) async {
    final item = await getById(id);
    if (item == null) return false;

    final updated = item.copyWith(completed: !item.completed);
    return await update(updated);
  }

  @override
  Future<List<TodoItemModel>> getCompleted() async {
    final entities = await _dao.getCompleted();
    return TodoMapper.toDomainList(entities);
  }

  @override
  Future<List<TodoItemModel>> getActive() async {
    final entities = await _dao.getActive();
    return TodoMapper.toDomainList(entities);
  }

  @override
  Stream<List<TodoItemModel>> watchActive() {
    return _dao.watchActive().map((entities) => TodoMapper.toDomainList(entities));
  }
}
