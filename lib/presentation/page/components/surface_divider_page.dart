import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class SurfaceDividerPage extends StatelessWidget {
  const SurfaceDividerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Surface & Divider', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Containers and separators for organizing content.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Surface - Basic
            _buildSection(
              context,
              'Surface - Basic',
              Surface(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'This is a basic surface with no elevation.',
                  style: context.typography.body1,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Surface - With Elevation
            _buildSection(
              context,
              'Surface - Elevated',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Surface(
                    elevation: 2,
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Elevation: 2',
                      style: context.typography.body1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Surface(
                    elevation: 4,
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Elevation: 4',
                      style: context.typography.body1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Surface(
                    elevation: 8,
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Elevation: 8',
                      style: context.typography.body1,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Surface - Custom Border Radius
            _buildSection(
              context,
              'Surface - Custom Radius',
              Surface(
                elevation: 4,
                borderRadius: BorderRadius.circular(16),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Custom Border Radius',
                      style: context.typography.h4,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This surface has a larger border radius for a softer appearance.',
                      style: context.typography.body2.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Surface - Card Example
            _buildSection(
              context,
              'Surface - Card Example',
              Surface(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: context.colors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Card Title',
                                style: context.typography.h4,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Card subtitle or description',
                                style: context.typography.body2.copyWith(
                                  color: context.colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'This is an example of using Surface as a card component. You can add any content here.',
                      style: context.typography.body1,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Button(
                          text: 'Cancel',
                          variant: ButtonVariant.ghost,
                          size: ButtonSize.small,
                          onPressed: () {},
                        ),
                        const SizedBox(width: 8),
                        Button(
                          text: 'Action',
                          size: ButtonSize.small,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Horizontal Divider
            _buildSection(
              context,
              'Horizontal Divider',
              Column(
                children: [
                  Text(
                    'Content above the divider',
                    style: context.typography.body1,
                  ),
                  const SizedBox(height: 12),
                  const HorizontalDivider(),
                  const SizedBox(height: 12),
                  Text(
                    'Content below the divider',
                    style: context.typography.body1,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Divider with Text
            _buildSection(
              context,
              'Divider with Text',
              Column(
                children: [
                  Row(
                    children: [
                      const Expanded(child: HorizontalDivider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text('OR', style: context.typography.body2),
                      ),
                      const Expanded(child: HorizontalDivider()),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Vertical Divider
            _buildSection(
              context,
              'Vertical Divider',
              SizedBox(
                height: 80,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          'Left',
                          style: context.typography.body1,
                        ),
                      ),
                    ),
                    const VerticalDivider(),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          'Middle',
                          style: context.typography.body1,
                        ),
                      ),
                    ),
                    const VerticalDivider(),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          'Right',
                          style: context.typography.body1,
                        ),
                      ),
                    ),
                  ],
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
