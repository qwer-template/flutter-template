import 'package:flutter/widgets.dart';
import 'routes/router.dart';
import 'package:flutter/material.dart';

import 'di/injection.dart';

void main() async {
  // 确保 Flutter 绑定已初始化
  WidgetsFlutterBinding.ensureInitialized();

  // 初始化依赖注入
  await configureDependencies();

  runApp(const MyApp());
}

/// The main app.
class MyApp extends StatelessWidget {
  /// Constructs a [MyApp]
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp.router(
      color: const Color(0xFFFFFFFF),
      routerConfig: appRouter,
    );
  }
}
