import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:qwer_template/presentation/page/components/all_components_page.dart';
import 'package:qwer_template/presentation/page/components/components_index_page.dart';
import 'package:qwer_template/presentation/page/components/button_page.dart';
import 'package:qwer_template/presentation/page/components/card_page.dart';
import 'package:qwer_template/presentation/page/components/chips_page.dart';
import 'package:qwer_template/presentation/page/components/dialog_toast_page.dart';
import 'package:qwer_template/presentation/page/components/dropdown_page.dart';
import 'package:qwer_template/presentation/page/components/form_controls_page.dart';
import 'package:qwer_template/presentation/page/components/input_page.dart';
import 'package:qwer_template/presentation/page/components/modal_bottom_sheet_page.dart';
import 'package:qwer_template/presentation/page/components/navigation_bar_page.dart';
import 'package:qwer_template/presentation/page/components/progress_page.dart';
import 'package:qwer_template/presentation/page/components/pull_to_refresh_page.dart';
import 'package:qwer_template/presentation/page/components/skeleton_page.dart';
import 'package:qwer_template/presentation/page/components/snackbar_page.dart';
import 'package:qwer_template/presentation/page/components/text_field_variants_page.dart';
import 'package:qwer_template/presentation/page/components/slider_page.dart';
import 'package:qwer_template/presentation/page/components/surface_divider_page.dart';
import 'package:qwer_template/presentation/page/components/tabs_page.dart';
import 'package:qwer_template/presentation/page/components/text_page.dart';
import 'package:qwer_template/presentation/page/components/top_bar_page.dart';
import 'package:qwer_template/presentation/page/todo_list_example.dart';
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
    GoRoute(
      path: '/all',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: AllComponentsPage(),
        );
      },
    ),
    GoRoute(
      path: '/button',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: ButtonPage(),
        );
      },
    ),
    GoRoute(
      path: '/form-controls',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: FormControlsPage(),
        );
      },
    ),
    GoRoute(
      path: '/input',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: InputPage(),
        );
      },
    ),
    GoRoute(
      path: '/slider',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: SliderPage(),
        );
      },
    ),
    GoRoute(
      path: '/chips',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: ChipsPage(),
        );
      },
    ),
    GoRoute(
      path: '/tabs',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: TabsPage(),
        );
      },
    ),
    GoRoute(
      path: '/dialog-toast',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: DialogToastPage(),
        );
      },
    ),
    GoRoute(
      path: '/surface-divider',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: SurfaceDividerPage(),
        );
      },
    ),
    GoRoute(
      path: '/skeleton',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: SkeletonPage(),
        );
      },
    ),
    GoRoute(
      path: '/card',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: CardPage(),
        );
      },
    ),
    GoRoute(
      path: '/progress',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: ProgressPage(),
        );
      },
    ),
    GoRoute(
      path: '/top-bar',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: TopBarPage(),
        );
      },
    ),
    GoRoute(
      path: '/dropdown',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: DropdownPage(),
        );
      },
    ),
    GoRoute(
      path: '/navigation-bar',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: NavigationBarPage(),
        );
      },
    ),
    GoRoute(
      path: '/modal-bottom-sheet',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: ModalBottomSheetPage(),
        );
      },
    ),
    GoRoute(
      path: '/pull-to-refresh',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: PullToRefreshPage(),
        );
      },
    ),
    GoRoute(
      path: '/snackbar',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: SnackbarPage(),
        );
      },
    ),
    GoRoute(
      path: '/text-field-variants',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: TextFieldVariantsPage(),
        );
      },
    ),
    GoRoute(
      path: '/text',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: TextPage(),
        );
      },
    ),
    GoRoute(
      path: '/todo',
      builder: (BuildContext context, GoRouterState state) {
        return const AppThemeData(
          child: TodoListPage(),
        );
      },
    ),
  ],
);
