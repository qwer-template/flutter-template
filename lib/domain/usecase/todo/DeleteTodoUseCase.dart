import 'package:injectable/injectable.dart';

import '../../repository/todo_repository.dart';

/// 删除待办事项用例
@injectable
class DeleteTodoUseCase {
  final TodoRepository _repository;

  DeleteTodoUseCase(this._repository);

  Future<bool> call(int id) async {
    return await _repository.delete(id);
  }
}
