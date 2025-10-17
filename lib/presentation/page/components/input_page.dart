import 'package:flutter/widgets.dart' hide Text, TextField;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _basicController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _basicController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    _searchController.dispose();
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
            Text('Input', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'A text input field for user data entry.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic Input
            _buildSection(
              context,
              'Basic',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _basicController,
                    placeholder: 'Enter text...',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // With Label
            _buildSection(
              context,
              'With Label',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _emailController,
                    label: 'Email',
                    placeholder: 'Enter your email',
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    label: 'Username',
                    placeholder: 'Choose a username',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Password Input
            _buildSection(
              context,
              'Password',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _passwordController,
                    label: 'Password',
                    placeholder: 'Enter your password',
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _searchController,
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
                  TextField(
                    placeholder: 'Amount',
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

            // States
            _buildSection(
              context,
              'States',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    placeholder: 'Enabled input',
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    placeholder: 'Disabled input',
                    enabled: false,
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
