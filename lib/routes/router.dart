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

/// Helper function to create a themed route
GoRoute _themedRoute({
  required String path,
  required Widget child,
}) {
  return GoRoute(
    path: path,
    builder: (BuildContext context, GoRouterState state) {
      return AppThemeData(child: child);
    },
  );
}

/// Application router configuration
final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    _themedRoute(path: '/', child: const ComponentsIndexPage()),
    _themedRoute(path: '/all', child: const AllComponentsPage()),
    _themedRoute(path: '/button', child: const ButtonPage()),
    _themedRoute(path: '/form-controls', child: const FormControlsPage()),
    _themedRoute(path: '/input', child: const InputPage()),
    _themedRoute(path: '/slider', child: const SliderPage()),
    _themedRoute(path: '/chips', child: const ChipsPage()),
    _themedRoute(path: '/tabs', child: const TabsPage()),
    _themedRoute(path: '/dialog-toast', child: const DialogToastPage()),
    _themedRoute(path: '/surface-divider', child: const SurfaceDividerPage()),
    _themedRoute(path: '/skeleton', child: const SkeletonPage()),
    _themedRoute(path: '/card', child: const CardPage()),
    _themedRoute(path: '/progress', child: const ProgressPage()),
    _themedRoute(path: '/top-bar', child: const TopBarPage()),
    _themedRoute(path: '/dropdown', child: const DropdownPage()),
    _themedRoute(path: '/navigation-bar', child: const NavigationBarPage()),
    _themedRoute(path: '/modal-bottom-sheet', child: const ModalBottomSheetPage()),
    _themedRoute(path: '/pull-to-refresh', child: const PullToRefreshPage()),
    _themedRoute(path: '/snackbar', child: const SnackbarPage()),
    _themedRoute(path: '/text-field-variants', child: const TextFieldVariantsPage()),
    _themedRoute(path: '/text', child: const TextPage()),
    _themedRoute(path: '/todo', child: const TodoListPage()),
  ],
);
