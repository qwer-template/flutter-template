import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ButtonPage extends StatelessWidget {
  const ButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Button', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Displays a button or a component that looks like a button.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Primary Variants
            _buildSection(
              context,
              'Primary',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Button(
                    text: 'Primary',
                    variant: ButtonVariant.primary,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Outlined',
                    variant: ButtonVariant.primaryOutlined,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Elevated',
                    variant: ButtonVariant.primaryElevated,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Ghost',
                    variant: ButtonVariant.primaryGhost,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Secondary Variants
            _buildSection(
              context,
              'Secondary',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Button(
                    text: 'Secondary',
                    variant: ButtonVariant.secondary,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Outlined',
                    variant: ButtonVariant.secondaryOutlined,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Elevated',
                    variant: ButtonVariant.secondaryElevated,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Ghost',
                    variant: ButtonVariant.secondaryGhost,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Destructive Variants
            _buildSection(
              context,
              'Destructive',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Button(
                    text: 'Destructive',
                    variant: ButtonVariant.destructive,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Outlined',
                    variant: ButtonVariant.destructiveOutlined,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Elevated',
                    variant: ButtonVariant.destructiveElevated,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Ghost',
                    variant: ButtonVariant.destructiveGhost,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Sizes
            _buildSection(
              context,
              'Sizes',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Button(
                    text: 'Small',
                    size: ButtonSize.small,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Default',
                    size: ButtonSize.defaultSize,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Large',
                    size: ButtonSize.large,
                    onPressed: () {},
                  ),
                  Button(
                    icon: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: context.colors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // With Icons
            _buildSection(
              context,
              'With Icons',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Button(
                    text: 'Login',
                    icon: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: context.colors.onPrimary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    iconPosition: IconPosition.start,
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Next',
                    icon: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: context.colors.onPrimary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    iconPosition: IconPosition.end,
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // States
            _buildSection(
              context,
              'States',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Button(
                    text: 'Enabled',
                    onPressed: () {},
                  ),
                  Button(
                    text: 'Disabled',
                    enabled: false,
                    onPressed: () {},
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
