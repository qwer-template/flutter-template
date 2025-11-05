import 'package:injectable/injectable.dart';

import '../../repository/todo_repository.dart';

/// 切换待办完成状态用例
@injectable
class ToggleTodoUseCase {
  final TodoRepository _repository;

  ToggleTodoUseCase(this._repository);

  Future<bool> call(int id) async {
    return await _repository.toggleCompleted(id);
  }
}
