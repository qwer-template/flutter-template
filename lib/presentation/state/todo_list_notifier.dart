import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/model/todo_item.dart';
import '../../domain/usecase/todo/CreateTodoUseCase.dart';
import '../../domain/usecase/todo/DeleteTodoUseCase.dart';
import '../../domain/usecase/todo/GetTodosUseCase.dart';
import '../../domain/usecase/todo/ToggleTodoUseCase.dart';

/// TodoList 状态管理
/// 使用 ChangeNotifier 进行状态管理
@injectable
class TodoListNotifier extends ChangeNotifier {
  final GetTodosUseCase _getTodosUseCase;
  final CreateTodoUseCase _createTodoUseCase;
  final ToggleTodoUseCase _toggleTodoUseCase;
  final DeleteTodoUseCase _deleteTodoUseCase;

  TodoListNotifier(
    this._getTodosUseCase,
    this._createTodoUseCase,
    this._toggleTodoUseCase,
    this._deleteTodoUseCase,
  ) {
    // 初始化时开始监听待办列表
    _startWatching();
  }

  // ==================== 状态 ====================
  List<TodoItemModel> _todos = [];
  List<TodoItemModel> get todos => _todos;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  StreamSubscription<List<TodoItemModel>>? _todosSubscription;

  // ==================== 过滤器 ====================
  TodoFilter _filter = TodoFilter.all;
  TodoFilter get filter => _filter;

  /// 获取过滤后的待办列表
  List<TodoItemModel> get filteredTodos {
    switch (_filter) {
      case TodoFilter.all:
        return _todos;
      case TodoFilter.active:
        return _todos.where((todo) => !todo.completed).toList();
      case TodoFilter.completed:
        return _todos.where((todo) => todo.completed).toList();
    }
  }

  /// 设置过滤器
  void setFilter(TodoFilter newFilter) {
    if (_filter != newFilter) {
      _filter = newFilter;
      notifyListeners();
    }
  }

  // ==================== 业务逻辑 ====================

  /// 开始监听待办列表（使用 Stream）
  void _startWatching() {
    _todosSubscription = _getTodosUseCase.watch().listen(
      (todos) {
        _todos = todos;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        notifyListeners();
      },
    );
  }

  /// 创建待办事项
  Future<void> createTodo(String title) async {
    try {
      _error = null;
      await _createTodoUseCase.call(title);
      // Stream 会自动更新 _todos
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// 切换完成状态
  Future<void> toggleTodo(int id) async {
    try {
      _error = null;
      await _toggleTodoUseCase.call(id);
      // Stream 会自动更新 _todos
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// 删除待办事项
  Future<void> deleteTodo(int id) async {
    try {
      _error = null;
      await _deleteTodoUseCase.call(id);
      // Stream 会自动更新 _todos
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// 统计信息
  int get totalCount => _todos.length;
  int get activeCount => _todos.where((todo) => !todo.completed).length;
  int get completedCount => _todos.where((todo) => todo.completed).length;

  @override
  void dispose() {
    _todosSubscription?.cancel();
    super.dispose();
  }
}

/// 过滤器枚举
enum TodoFilter {
  all,
  active,
  completed,
}
