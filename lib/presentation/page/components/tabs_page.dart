import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class TabsPage extends StatefulWidget {
  const TabsPage({super.key});

  @override
  State<TabsPage> createState() => _TabsPageState();
}

class _TabsPageState extends State<TabsPage> {
  int _selectedIndex1 = 0;
  int _selectedIndex2 = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tabs', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'A set of layered sections of content—known as tab panels—that are displayed one at a time.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic Tabs
            _buildSection(
              context,
              'Basic',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tabs(
                    tabs: const [
                      TabItem(label: 'Home'),
                      TabItem(label: 'Profile'),
                      TabItem(label: 'Settings'),
                    ],
                    selectedIndex: _selectedIndex1,
                    onTabSelected: (index) {
                      setState(() {
                        _selectedIndex1 = index;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTabContent(_selectedIndex1),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // More Tabs
            _buildSection(
              context,
              'Multiple Options',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tabs(
                    tabs: const [
                      TabItem(label: 'Overview'),
                      TabItem(label: 'Details'),
                      TabItem(label: 'Analytics'),
                      TabItem(label: 'Reports'),
                    ],
                    selectedIndex: _selectedIndex2,
                    onTabSelected: (index) {
                      setState(() {
                        _selectedIndex2 = index;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildTabContent2(_selectedIndex2),
                ],
              ),
            ),
          ],
        ),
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

  Widget _buildTabContent(int index) {
    final contents = [
      'Home content goes here. This is the main landing page.',
      'Profile content goes here. View and edit your profile information.',
      'Settings content goes here. Manage your preferences and account settings.',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.outline),
      ),
      child: Text(
        contents[index],
        style: context.typography.body1,
      ),
    );
  }

  Widget _buildTabContent2(int index) {
    final contents = [
      'Overview: See a summary of all your data.',
      'Details: Dive deep into specific metrics.',
      'Analytics: View charts and trends.',
      'Reports: Generate and export reports.',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.outline),
      ),
      child: Text(
        contents[index],
        style: context.typography.body1,
      ),
    );
  }
}
