import 'package:flutter/widgets.dart' hide Text;
import 'package:go_router/go_router.dart';
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ComponentsIndexPage extends StatelessWidget {
  const ComponentsIndexPage({super.key});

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
                  'Components',
                  style: context.typography.h1,
                ),
                const SizedBox(height: 8),
                Text(
                  'A collection of reusable UI components.',
                  style: context.typography.body1.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),

                // Components Grid
                _buildComponentsGrid(context),
              ],
            ),
          ),
        ),

        // Toast overlay
        const Toast(),
      ],
    );
  }

  Widget _buildComponentsGrid(BuildContext context) {
    final components = [
      _ComponentCard(
        name: 'All Components',
        description: 'View all components in a single page.',
        path: '/all',
      ),
      _ComponentCard(
        name: 'Text',
        description: 'Typography styles for displaying text.',
        path: '/text',
      ),
      _ComponentCard(
        name: 'Button',
        description: 'Displays a button or a component that looks like a button.',
        path: '/button',
      ),
      _ComponentCard(
        name: 'Form Controls',
        description: 'Checkboxes, radio buttons, and switches.',
        path: '/form-controls',
      ),
      _ComponentCard(
        name: 'Input',
        description: 'A text input field for user data entry.',
        path: '/input',
      ),
      _ComponentCard(
        name: 'Slider',
        description: 'An input where the user selects a value from within a given range.',
        path: '/slider',
      ),
      _ComponentCard(
        name: 'Chips',
        description: 'Compact elements that represent an input, attribute, or action.',
        path: '/chips',
      ),
      _ComponentCard(
        name: 'Tabs',
        description: 'A set of layered sections of content displayed one at a time.',
        path: '/tabs',
      ),
      _ComponentCard(
        name: 'Dialog & Toast',
        description: 'Modal dialogs and toast notifications for user interactions.',
        path: '/dialog-toast',
      ),
      _ComponentCard(
        name: 'Surface & Divider',
        description: 'Containers and separators for organizing content.',
        path: '/surface-divider',
      ),
      _ComponentCard(
        name: 'Skeleton',
        description: 'Loading placeholders that mimic the structure of content.',
        path: '/skeleton',
      ),
      _ComponentCard(
        name: 'Card',
        description: 'A container for grouping related information.',
        path: '/card',
      ),
      _ComponentCard(
        name: 'Progress Indicators',
        description: 'Visual indicators for loading and progress states.',
        path: '/progress',
      ),
      _ComponentCard(
        name: 'Top Bar',
        description: 'Navigation bars that appear at the top of the screen.',
        path: '/top-bar',
      ),
      _ComponentCard(
        name: 'Dropdown',
        description: 'Select an option from a dropdown list or menu.',
        path: '/dropdown',
      ),
      _ComponentCard(
        name: 'Navigation Bar',
        description: 'Bottom navigation bar for app navigation.',
        path: '/navigation-bar',
      ),
      _ComponentCard(
        name: 'Modal Bottom Sheet',
        description: 'A modal overlay that slides up from the bottom.',
        path: '/modal-bottom-sheet',
      ),
      _ComponentCard(
        name: 'Pull to Refresh',
        description: 'Pull down to refresh the content.',
        path: '/pull-to-refresh',
      ),
      _ComponentCard(
        name: 'Snackbar',
        description: 'Brief messages with optional actions.',
        path: '/snackbar',
      ),
      _ComponentCard(
        name: 'TextField Variants',
        description: 'Different text input field styles.',
        path: '/text-field-variants',
      ),
      _ComponentCard(
        name: 'TodoList Example',
        description: 'Full example with Drift database, Clean Architecture, and DI.',
        path: '/todo',
      ),
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: components.map((component) {
        return SizedBox(
          width: 300,
          child: GestureDetector(
            onTap: () => context.go(component.path),
            child: Surface(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    component.name,
                    style: context.typography.h3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    component.description,
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'View →',
                        style: context.typography.body2.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ComponentCard {
  final String name;
  final String description;
  final String path;

  _ComponentCard({
    required this.name,
    required this.description,
    required this.path,
  });
}
