import 'package:flutter/widgets.dart';
import 'router.dart';

void main() {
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
