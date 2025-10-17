import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Progress Indicators', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Visual indicators for loading and progress states.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Circular Progress - Determinate
            _buildSection(
              context,
              'Circular Progress - Determinate',
              Row(
                children: [
                  CircularProgressIndicator(value: 0.25, size: 48),
                  const SizedBox(width: 16),
                  CircularProgressIndicator(value: 0.5, size: 48),
                  const SizedBox(width: 16),
                  CircularProgressIndicator(value: 0.75, size: 48),
                  const SizedBox(width: 16),
                  CircularProgressIndicator(value: 1.0, size: 48),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Circular Progress - Indeterminate
            _buildSection(
              context,
              'Circular Progress - Indeterminate',
              Row(
                children: const [
                  CircularProgressIndicator(size: 48),
                  SizedBox(width: 16),
                  CircularProgressIndicator(size: 32),
                  SizedBox(width: 16),
                  CircularProgressIndicator(size: 24),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Linear Progress - Determinate
            _buildSection(
              context,
              'Linear Progress - Determinate',
              Column(
                children: [
                  LinearProgressIndicator(value: 0.25),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: 0.5),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(value: 0.75),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Linear Progress - Indeterminate
            _buildSection(
              context,
              'Linear Progress - Indeterminate',
              const LinearProgressIndicator(),
            ),

            const SizedBox(height: 24),

            // Custom Colors
            _buildSection(
              context,
              'Custom Colors',
              Column(
                children: [
                  Row(
                    children: [
                      CircularProgressIndicator(
                        value: 0.75,
                        size: 48,
                        color: const Color(0xFFFF3B30),
                      ),
                      const SizedBox(width: 16),
                      CircularProgressIndicator(
                        value: 0.75,
                        size: 48,
                        color: const Color(0xFF34C759),
                      ),
                      const SizedBox(width: 16),
                      CircularProgressIndicator(
                        value: 0.75,
                        size: 48,
                        color: const Color(0xFFFFCC00),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: 0.75,
                    color: const Color(0xFFFF3B30),
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: 0.75,
                    color: const Color(0xFF34C759),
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
