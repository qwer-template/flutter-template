import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:qwer_template/presentation/page/components/components_index_page.dart';
import 'package:qwer_template/presentation/theme/theme.dart';

/// 应用路由配置
final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: ComponentsIndexPage(),
        );
      },
    ),
  ],
);
