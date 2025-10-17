import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class DropdownPage extends StatefulWidget {
  const DropdownPage({super.key});

  @override
  State<DropdownPage> createState() => _DropdownPageState();
}

class _DropdownPageState extends State<DropdownPage> {
  String _selectedValue1 = 'option1';
  String _selectedValue2 = 'small';
  String _selectedValue3 = 'red';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dropdown', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Select an option from a dropdown list.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic Dropdown
            _buildSection(
              context,
              'Basic Dropdown',
              Dropdown<String>(
                value: _selectedValue1,
                items: const [
                  DropdownItem(value: 'option1', label: 'Option 1'),
                  DropdownItem(value: 'option2', label: 'Option 2'),
                  DropdownItem(value: 'option3', label: 'Option 3'),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedValue1 = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // Dropdown with Placeholder
            _buildSection(
              context,
              'Size Selector',
              Dropdown<String>(
                value: _selectedValue2,
                placeholder: 'Select size',
                items: const [
                  DropdownItem(value: 'small', label: 'Small'),
                  DropdownItem(value: 'medium', label: 'Medium'),
                  DropdownItem(value: 'large', label: 'Large'),
                  DropdownItem(value: 'xlarge', label: 'Extra Large'),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedValue2 = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // Color Selector
            _buildSection(
              context,
              'Color Selector',
              Dropdown<String>(
                value: _selectedValue3,
                items: const [
                  DropdownItem(value: 'red', label: 'Red'),
                  DropdownItem(value: 'green', label: 'Green'),
                  DropdownItem(value: 'blue', label: 'Blue'),
                  DropdownItem(value: 'yellow', label: 'Yellow'),
                  DropdownItem(value: 'purple', label: 'Purple'),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedValue3 = value;
                  });
                  ToastManager().show('Selected: $value');
                },
              ),
            ),

            const SizedBox(height: 24),

            // Disabled Dropdown
            _buildSection(
              context,
              'Disabled Dropdown',
              Dropdown<String>(
                value: 'option1',
                enabled: false,
                items: const [
                  DropdownItem(value: 'option1', label: 'Option 1'),
                  DropdownItem(value: 'option2', label: 'Option 2'),
                ],
                onChanged: null,
              ),
            ),

            const SizedBox(height: 24),

            // DropdownMenu Example
            _buildSection(
              context,
              'Dropdown Menu (Context Menu)',
              DropdownMenuBox(
                trigger: (expanded, onClick) => Button(
                  text: 'Open Menu',
                  variant: ButtonVariant.secondary,
                  onPressed: onClick,
                ),
                items: const [
                  MenuItem(
                    id: 'edit',
                    text: 'Edit',
                  ),
                  MenuItem(
                    id: 'copy',
                    text: 'Copy',
                  ),
                  MenuItem(
                    id: 'share',
                    text: 'Share',
                    showDivider: true,
                  ),
                  MenuItem(
                    id: 'delete',
                    text: 'Delete',
                    destructive: true,
                  ),
                ],
                onItemClick: (item) {
                  ToastManager().show('${item.text} clicked');
                },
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
