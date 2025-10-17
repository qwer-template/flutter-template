import 'package:flutter/widgets.dart' hide Text, TextField;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class TextFieldVariantsPage extends StatefulWidget {
  const TextFieldVariantsPage({super.key});

  @override
  State<TextFieldVariantsPage> createState() => _TextFieldVariantsPageState();
}

class _TextFieldVariantsPageState extends State<TextFieldVariantsPage> {
  final _outlinedController = TextEditingController();
  final _underlinedController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _outlinedController.dispose();
    _underlinedController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TextField Variants', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Different text input field styles.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Outlined TextField
            _buildSection(
              context,
              'Outlined TextField',
              Column(
                children: [
                  OutlinedTextField(
                    controller: _outlinedController,
                    label: 'Email',
                    placeholder: 'Enter your email',
                  ),
                  const SizedBox(height: 12),
                  OutlinedTextField(
                    label: 'Username',
                    placeholder: 'Choose a username',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Underlined TextField
            _buildSection(
              context,
              'Underlined TextField',
              Column(
                children: [
                  UnderlinedTextField(
                    controller: _underlinedController,
                    label: 'Full Name',
                    placeholder: 'Enter your full name',
                  ),
                  const SizedBox(height: 12),
                  UnderlinedTextField(
                    label: 'Phone Number',
                    placeholder: 'Enter your phone number',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Password Fields
            _buildSection(
              context,
              'Password Fields',
              Column(
                children: [
                  OutlinedTextField(
                    controller: _passwordController,
                    label: 'Password (Outlined)',
                    placeholder: 'Enter password',
                    obscureText: true,
                  ),
                  const SizedBox(height: 12),
                  UnderlinedTextField(
                    label: 'Password (Underlined)',
                    placeholder: 'Enter password',
                    obscureText: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // With Icons
            _buildSection(
              context,
              'With Icons',
              Column(
                children: [
                  OutlinedTextField(
                    label: 'Search',
                    placeholder: 'Search...',
                    prefixIcon: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: context.colors.textSecondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  UnderlinedTextField(
                    label: 'Amount',
                    placeholder: '0.00',
                    suffixIcon: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: context.colors.textSecondary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Disabled State
            _buildSection(
              context,
              'Disabled State',
              Column(
                children: [
                  OutlinedTextField(
                    label: 'Disabled (Outlined)',
                    placeholder: 'Cannot edit',
                    enabled: false,
                  ),
                  const SizedBox(height: 12),
                  UnderlinedTextField(
                    label: 'Disabled (Underlined)',
                    placeholder: 'Cannot edit',
                    enabled: false,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Multiline
            _buildSection(
              context,
              'Multiline Input',
              Column(
                children: [
                  OutlinedTextField(
                    label: 'Message (Outlined)',
                    placeholder: 'Enter your message',
                    maxLines: 4,
                  ),
                  const SizedBox(height: 12),
                  UnderlinedTextField(
                    label: 'Comments (Underlined)',
                    placeholder: 'Enter your comments',
                    maxLines: 3,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Comparison
            _buildSection(
              context,
              'Comparison',
              Surface(
                elevation: 2,
                borderRadius: BorderRadius.circular(12),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'When to use:',
                      style: context.typography.h4,
                    ),
                    const SizedBox(height: 12),
                    _buildComparisonItem(
                      context,
                      'Outlined TextField',
                      'Best for forms with clear boundaries and structure',
                    ),
                    const SizedBox(height: 8),
                    _buildComparisonItem(
                      context,
                      'Underlined TextField',
                      'Best for minimal, compact designs',
                    ),
                    const SizedBox(height: 8),
                    _buildComparisonItem(
                      context,
                      'Basic TextField',
                      'Best for most general use cases',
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

  Widget _buildComparisonItem(
      BuildContext context, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.only(top: 6, right: 8),
          decoration: BoxDecoration(
            color: context.colors.primary,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.typography.body2,
              ),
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
