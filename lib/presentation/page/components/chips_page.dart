import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ChipsPage extends StatefulWidget {
  const ChipsPage({super.key});

  @override
  State<ChipsPage> createState() => _ChipsPageState();
}

class _ChipsPageState extends State<ChipsPage> {
  bool _selected1 = false;
  bool _selected2 = true;
  bool _selected3 = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chips', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Compact elements that represent an input, attribute, or action.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Default Chips
            _buildSection(
              context,
              'Default',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  Chip(label: 'Default'),
                  Chip(label: 'React'),
                  Chip(label: 'Flutter'),
                  Chip(label: 'Vue'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Outlined Chips
            _buildSection(
              context,
              'Outlined',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  OutlinedChip(label: 'Outlined'),
                  OutlinedChip(label: 'TypeScript'),
                  OutlinedChip(label: 'JavaScript'),
                  OutlinedChip(label: 'Dart'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Elevated Chips
            _buildSection(
              context,
              'Elevated',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  ElevatedChip(label: 'Elevated'),
                  ElevatedChip(label: 'Design'),
                  ElevatedChip(label: 'Development'),
                  ElevatedChip(label: 'Testing'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Selected State
            _buildSection(
              context,
              'Selectable',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _selected1 = !_selected1),
                    child: Chip(
                      label: 'Option 1',
                      selected: _selected1,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _selected2 = !_selected2),
                    child: Chip(
                      label: 'Option 2',
                      selected: _selected2,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _selected3 = !_selected3),
                    child: Chip(
                      label: 'Option 3',
                      selected: _selected3,
                    ),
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
                children: const [
                  Chip(label: 'Enabled'),
                  Chip(label: 'Selected', selected: true),
                  Chip(label: 'Disabled', enabled: false),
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
