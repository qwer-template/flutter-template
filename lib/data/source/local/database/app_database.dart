import 'package:drift/drift.dart';
import 'package:drift/web.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// TodoItems 表定义
/// 类似 Kotlin SQLDelight 的表定义
class TodoItems extends Table {
  /// 主键，自增
  IntColumn get id => integer().autoIncrement()();

  /// 标题
  TextColumn get title => text().withLength(min: 1, max: 255)();

  /// 是否完成
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  /// 创建时间
  DateTimeColumn get createdAt => dateTime()();
}

/// App 数据库
/// 类似 Kotlin 的 AppDatabaseWrapper
@DriftDatabase(tables: [TodoItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  /// 获取数据库连接
  /// 支持 Web 和移动端
  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'app_database',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
