import 'package:injectable/injectable.dart';

import '../../model/todo_item.dart';
import '../../repository/todo_repository.dart';

/// 获取所有待办事项用例
@injectable
class GetTodosUseCase {
  final TodoRepository _repository;

  GetTodosUseCase(this._repository);

  /// 一次性获取所有待办
  Future<List<TodoItemModel>> call() async {
    return await _repository.getAll();
  }

  /// 监听所有待办（Stream）
  Stream<List<TodoItemModel>> watch() {
    return _repository.watchAll();
  }

  /// 监听未完成的待办
  Stream<List<TodoItemModel>> watchActive() {
    return _repository.watchActive();
  }
}
