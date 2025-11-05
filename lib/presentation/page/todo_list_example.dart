import 'package:flutter/widgets.dart' hide Text;
import 'package:provider/provider.dart';

import '../../di/injection.dart';
import '../state/todo_list_notifier.dart';
import '../ui/widgets/widgets.dart';
import '../theme/theme.dart';

/// TodoList 示例页面
/// 展示如何使用 Drift 数据库 + Clean Architecture + 依赖注入
class TodoListPage extends StatelessWidget {
  const TodoListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // 使用 getIt 获取 TodoListNotifier
      create: (_) => getIt<TodoListNotifier>(),
      child: const TodoListView(),
    );
  }
}

class TodoListView extends StatelessWidget {
  const TodoListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: Column(
        children: [
          // 顶部栏
          _buildTopBar(context),

          // 统计信息
          _buildStats(context),

          // 待办列表
          Expanded(
            child: Consumer<TodoListNotifier>(
              builder: (context, notifier, child) {
                if (notifier.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (notifier.error != null) {
                  return Center(
                    child: Text(
                      '错误: ${notifier.error}',
                      style: context.typography.body1,
                    ),
                  );
                }

                final todos = notifier.filteredTodos;

                if (todos.isEmpty) {
                  return Center(
                    child: Text(
                      '没有待办事项',
                      style: context.typography.body1,
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Surface(
                        elevation: 1,
                        borderRadius: BorderRadius.circular(8),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Checkbox(
                              value: todo.completed,
                              onChanged: (_) => context.read<TodoListNotifier>().toggleTodo(todo.id),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    todo.title,
                                    style: context.typography.body1.copyWith(
                                      decoration: todo.completed
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '创建于: ${_formatDate(todo.createdAt)}',
                                    style: context.typography.body3.copyWith(
                                      color: context.colors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _showDeleteDialog(context, todo.id),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  '🗑️',
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // 添加按钮
          Padding(
            padding: const EdgeInsets.all(16),
            child: Button(
              onPressed: () => _showAddDialog(context),
              text: '添加待办',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(
          bottom: BorderSide(
            color: context.colors.outline,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '待办列表',
            style: context.typography.h2,
          ),
          Consumer<TodoListNotifier>(
            builder: (context, notifier, child) {
              return Row(
                children: [
                  _buildFilterChip(context, '全部', TodoFilter.all, notifier),
                  const SizedBox(width: 8),
                  _buildFilterChip(context, '未完成', TodoFilter.active, notifier),
                  const SizedBox(width: 8),
                  _buildFilterChip(context, '已完成', TodoFilter.completed, notifier),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label, TodoFilter filter, TodoListNotifier notifier) {
    final isSelected = notifier.filter == filter;
    return GestureDetector(
      onTap: () => notifier.setFilter(filter),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : context.colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? context.colors.primary : context.colors.outline,
          ),
        ),
        child: Text(
          label,
          style: context.typography.label2.copyWith(
            color: isSelected ? context.colors.onPrimary : context.colors.text,
          ),
        ),
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    return Consumer<TodoListNotifier>(
      builder: (context, notifier, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Text(
            '总计: ${notifier.totalCount} | 未完成: ${notifier.activeCount} | 已完成: ${notifier.completedCount}',
            style: context.typography.body2.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} '
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _showAddDialog(BuildContext context) {
    final controller = TextEditingController();
    final notifier = context.read<TodoListNotifier>();

    AlertDialog.show(
      context: context,
      builder: (dialogContext) {
        // 需要重新包裹 AppThemeData 以确保对话框内的组件可以访问主题
        return AppThemeData(
          child: AlertDialog(
            title: '添加待办',
            contentWidget: TextField(
              controller: controller,
              placeholder: '请输入待办事项',
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  notifier.createTodo(value);
                  Navigator.of(dialogContext).pop();
                }
              },
            ),
            actions: [
              AlertDialogAction(
                text: '取消',
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              AlertDialogAction(
                text: '添加',
                isPrimary: true,
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    notifier.createTodo(controller.text);
                    Navigator.of(dialogContext).pop();
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, int id) {
    final notifier = context.read<TodoListNotifier>();

    AlertDialog.show(
      context: context,
      builder: (dialogContext) {
        // 需要重新包裹 AppThemeData 以确保对话框内的组件可以访问主题
        return AppThemeData(
          child: AlertDialog(
            title: '确认删除',
            content: '确定要删除这个待办事项吗？',
            actions: [
              AlertDialogAction(
                text: '取消',
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              AlertDialogAction(
                text: '删除',
                variant: ButtonVariant.destructive,
                onPressed: () {
                  notifier.deleteTodo(id);
                  Navigator.of(dialogContext).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
