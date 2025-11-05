import 'package:injectable/injectable.dart';

import '../../repository/todo_repository.dart';

/// 创建待办事项用例
@injectable
class CreateTodoUseCase {
  final TodoRepository _repository;

  CreateTodoUseCase(this._repository);

  Future<int> call(String title) async {
    if (title.trim().isEmpty) {
      throw ArgumentError('标题不能为空');
    }

    return await _repository.create(title.trim());
  }
}
