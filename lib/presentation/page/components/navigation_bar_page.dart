import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class NavigationBarPage extends StatefulWidget {
  const NavigationBarPage({super.key});

  @override
  State<NavigationBarPage> createState() => _NavigationBarPageState();
}

class _NavigationBarPageState extends State<NavigationBarPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Navigation Bar', style: context.typography.h1),
                  const SizedBox(height: 8),
                  Text(
                    'Bottom navigation bar for app navigation.',
                    style: context.typography.body1.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Basic NavigationBar
                  _buildSection(
                    context,
                    'Basic Navigation Bar',
                    Column(
                      children: [
                        Text(
                          'Selected Index: $_selectedIndex',
                          style: context.typography.body1,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'See the navigation bar at the bottom of the screen',
                          style: context.typography.body2.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Description
                  _buildSection(
                    context,
                    'Features',
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFeatureItem(
                          context,
                          'Multiple Items',
                          'Support multiple navigation items',
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureItem(
                          context,
                          'Icons',
                          'Each item can have an icon',
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureItem(
                          context,
                          'Labels',
                          'Text labels for each navigation item',
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureItem(
                          context,
                          'Selected State',
                          'Visual feedback for selected item',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // NavigationBar at bottom
          NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            items: [
              NavigationBarItem(
                label: 'Home',
                icon: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _selectedIndex == 0
                        ? context.colors.primary
                        : context.colors.textSecondary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              NavigationBarItem(
                label: 'Search',
                icon: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _selectedIndex == 1
                        ? context.colors.primary
                        : context.colors.textSecondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              NavigationBarItem(
                label: 'Profile',
                icon: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _selectedIndex == 2
                        ? context.colors.primary
                        : context.colors.textSecondary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.typography.h3),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildFeatureItem(
      BuildContext context, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 6, right: 12),
          decoration: BoxDecoration(
            color: context.colors.primary,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.typography.body1),
              Text(
                description,
                style: context.typography.body2.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
