import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';
import 'button_page.dart';
import 'card_page.dart';
import 'chips_page.dart';
import 'dialog_toast_page.dart';
import 'dropdown_page.dart';
import 'form_controls_page.dart';
import 'input_page.dart';
import 'modal_bottom_sheet_page.dart';
import 'navigation_bar_page.dart';
import 'progress_page.dart';
import 'pull_to_refresh_page.dart';
import 'skeleton_page.dart';
import 'snackbar_page.dart';
import 'text_field_variants_page.dart';
import 'slider_page.dart';
import 'surface_divider_page.dart';
import 'tabs_page.dart';
import 'top_bar_page.dart';

class AllComponentsPage extends StatelessWidget {
  const AllComponentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: context.colors.background,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'All Components',
                  style: context.typography.h1,
                ),
                const SizedBox(height: 8),
               
                const SizedBox(height: 32),

                // Button Section
                const ButtonPage(),
                const SizedBox(height: 48),

                // Form Controls Section
                const FormControlsPage(),
                const SizedBox(height: 48),

                // Input Section
                const InputPage(),
                const SizedBox(height: 48),

                // Slider Section
                const SliderPage(),
                const SizedBox(height: 48),

                // Chips Section
                const ChipsPage(),
                const SizedBox(height: 48),

                // Tabs Section
                const TabsPage(),
                const SizedBox(height: 48),

                // Dialog & Toast Section
                const DialogToastPage(),
                const SizedBox(height: 48),

                // Surface & Divider Section
                const SurfaceDividerPage(),
                const SizedBox(height: 48),

                // Skeleton Section
                const SkeletonPage(),
                const SizedBox(height: 48),

                // Card Section
                const CardPage(),
                const SizedBox(height: 48),

                // Progress Indicators Section
                const ProgressPage(),
                const SizedBox(height: 48),

                // Top Bar Section
                const TopBarPage(),
                const SizedBox(height: 48),

                // Dropdown Section
                const DropdownPage(),
                const SizedBox(height: 48),

                // Navigation Bar Section
                const NavigationBarPage(),
                const SizedBox(height: 48),

                // Modal Bottom Sheet Section
                const ModalBottomSheetPage(),
                const SizedBox(height: 48),

                // Pull to Refresh Section
                const PullToRefreshPage(),
                const SizedBox(height: 48),

                // Snackbar Section
                const SnackbarPage(),
                const SizedBox(height: 48),

                // TextField Variants Section
                const TextFieldVariantsPage(),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),

        // Toast overlay
        const Toast(),
      ],
    );
  }
}
