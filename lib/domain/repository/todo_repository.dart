import '../model/todo_item.dart';

/// TodoRepository 接口
/// 定义待办事项的数据操作规范
abstract class TodoRepository {
  /// 监听所有待办事项
  Stream<List<TodoItemModel>> watchAll();

  /// 获取所有待办事项
  Future<List<TodoItemModel>> getAll();

  /// 根据 ID 获取待办事项
  Future<TodoItemModel?> getById(int id);

  /// 创建待办事项
  Future<int> create(String title);

  /// 更新待办事项
  Future<bool> update(TodoItemModel item);

  /// 删除待办事项
  Future<bool> delete(int id);

  /// 删除所有待办事项
  Future<void> deleteAll();

  /// 切换完成状态
  Future<bool> toggleCompleted(int id);

  /// 获取已完成的待办事项
  Future<List<TodoItemModel>> getCompleted();

  /// 获取未完成的待办事项
  Future<List<TodoItemModel>> getActive();

  /// 监听未完成的待办事项
  Stream<List<TodoItemModel>> watchActive();
}
