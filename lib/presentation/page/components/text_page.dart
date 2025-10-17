import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class TextPage extends StatelessWidget {
  const TextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Text', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Typography styles and text components.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Headings
            _buildSection(
              context,
              'Headings',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Heading 1', style: context.typography.h1),
                  const SizedBox(height: 8),
                  Text('Heading 2', style: context.typography.h2),
                  const SizedBox(height: 8),
                  Text('Heading 3', style: context.typography.h3),
                  const SizedBox(height: 8),
                  Text('Heading 4', style: context.typography.h4),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Body Text
            _buildSection(
              context,
              'Body Text',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Body 1: The quick brown fox jumps over the lazy dog.',
                    style: context.typography.body1,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Body 2: The quick brown fox jumps over the lazy dog.',
                    style: context.typography.body2,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Body 3: The quick brown fox jumps over the lazy dog.',
                    style: context.typography.body3,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Labels
            _buildSection(
              context,
              'Labels',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Label 1', style: context.typography.label1),
                  const SizedBox(height: 8),
                  Text('Label 2', style: context.typography.label2),
                  const SizedBox(height: 8),
                  Text('Label 3', style: context.typography.label3),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Special Styles
            _buildSection(
              context,
              'Special Styles',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Button Text', style: context.typography.button),
                  const SizedBox(height: 8),
                  Text('Input Text', style: context.typography.input),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Text Colors
            _buildSection(
              context,
              'Text Colors',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Primary Text Color',
                    style: context.typography.body1.copyWith(
                      color: context.colors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Secondary Text Color',
                    style: context.typography.body1.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Disabled Text Color',
                    style: context.typography.body1.copyWith(
                      color: context.colors.textDisabled,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Primary Color',
                    style: context.typography.body1.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Error Color',
                    style: context.typography.body1.copyWith(
                      color: context.colors.error,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Paragraph Example
            _buildSection(
              context,
              'Paragraph Example',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Article Title', style: context.typography.h2),
                  const SizedBox(height: 8),
                  Text(
                    'Subtitle or description',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                    'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. '
                    'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.',
                    style: context.typography.body1,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Duis aute irure dolor in reprehenderit in voluptate velit esse '
                    'cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat '
                    'cupidatat non proident.',
                    style: context.typography.body1,
                  ),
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
}
