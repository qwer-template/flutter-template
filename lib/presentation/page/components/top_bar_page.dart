import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class TopBarPage extends StatelessWidget {
  const TopBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Top Bar', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Navigation bars that appear at the top of the screen.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic TopBar
            _buildSection(
              context,
              'Basic TopBar',
              TopBar(
                title: 'Page Title',
              ),
            ),

            const SizedBox(height: 24),

            // TopBar with Leading
            _buildSection(
              context,
              'TopBar with Leading',
              TopBar(
                leading: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                title: 'Page Title',
              ),
            ),

            const SizedBox(height: 24),

            // TopBar with Actions
            _buildSection(
              context,
              'TopBar with Actions',
              TopBar(
                title: 'Page Title',
                actions: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: context.colors.textSecondary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: context.colors.textSecondary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // CenteredTopBar
            _buildSection(
              context,
              'Centered TopBar',
              CenteredTopBar(
                leading: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                title: 'Centered Title',
                actions: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: context.colors.textSecondary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ActionTopBar
            _buildSection(
              context,
              'Action TopBar',
              ActionTopBar(
                leading: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                title: 'Action Bar',
                action: Button(
                  text: 'Done',
                  size: ButtonSize.small,
                  onPressed: () {},
                ),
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
}
