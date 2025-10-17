import 'package:flutter/widgets.dart' hide Text, Switch, Slider, TextField;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ComponentsPreviewPage extends StatefulWidget {
  const ComponentsPreviewPage({super.key});

  @override
  State<ComponentsPreviewPage> createState() => _ComponentsPreviewPageState();
}

class _ComponentsPreviewPageState extends State<ComponentsPreviewPage> {
  bool _checkboxValue = false;
  bool _switchValue = false;
  String _radioValue = 'option1';
  double _sliderValue = 0.5;
  int _selectedTabIndex = 0;
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Container(
        height: 56,
        color: context.colors.surface,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Text(
              'Components Preview',
              style: context.typography.h3,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Buttons
            _buildSection(
              'Buttons',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                        text: 'Secondary',
                        variant: ButtonVariant.secondary,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Destructive',
                        variant: ButtonVariant.destructive,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Outlined',
                        variant: ButtonVariant.primaryOutlined,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Ghost',
                        variant: ButtonVariant.ghost,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Small',
                        size: ButtonSize.small,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Large',
                        size: ButtonSize.large,
                        onPressed: () {},
                      ),
                      Button(
                        text: 'Disabled',
                        enabled: false,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Form Controls
            _buildSection(
              'Form Controls',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _checkboxValue,
                        onChanged: (value) {
                          setState(() {
                            _checkboxValue = value;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      Text('Checkbox', style: context.typography.body1),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Switch(
                        value: _switchValue,
                        onChanged: (value) {
                          setState(() {
                            _switchValue = value;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      Text('Switch', style: context.typography.body1),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      RadioButton<String>(
                        value: 'option1',
                        groupValue: _radioValue,
                        onChanged: (value) {
                          setState(() {
                            _radioValue = value!;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      Text('Option 1', style: context.typography.body1),
                      const SizedBox(width: 16),
                      RadioButton<String>(
                        value: 'option2',
                        groupValue: _radioValue,
                        onChanged: (value) {
                          setState(() {
                            _radioValue = value!;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      Text('Option 2', style: context.typography.body1),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // TextField
            _buildSection(
              'Text Field',
              Column(
                children: [
                  TextField(
                    controller: _textController,
                    label: 'Email',
                    placeholder: 'Enter your email',
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    label: 'Password',
                    placeholder: 'Enter your password',
                    obscureText: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Slider
            _buildSection(
              'Slider',
              Column(
                children: [
                  Slider(
                    value: _sliderValue,
                    onChanged: (value) {
                      setState(() {
                        _sliderValue = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Value: ${(_sliderValue * 100).toInt()}%',
                    style: context.typography.body2,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Chips
            _buildSection(
              'Chips',
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: 'Chip'),
                  Chip(label: 'Selected', selected: true),
                  OutlinedChip(label: 'Outlined'),
                  ElevatedChip(label: 'Elevated'),
                  Chip(label: 'Disabled', enabled: false),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tabs
            _buildSection(
              'Tabs',
              Tabs(
                tabs: const [
                  TabItem(label: 'Home'),
                  TabItem(label: 'Profile'),
                  TabItem(label: 'Settings'),
                ],
                selectedIndex: _selectedTabIndex,
                onTabSelected: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // Dividers
            _buildSection(
              'Dividers',
              Column(
                children: [
                  const HorizontalDivider(),
                  const SizedBox(height: 12),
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

            // Surface
            _buildSection(
              'Surface',
              Surface(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Surface Component', style: context.typography.h4),
                    const SizedBox(height: 8),
                    Text(
                      'A container with elevation and rounded corners',
                      style: context.typography.body2.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Skeleton
            _buildSection(
              'Skeleton',
              Column(
                children: [
                  Skeleton(
                    width: double.infinity,
                    height: 100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Skeleton.circle(size: 48),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Skeleton(
                              width: double.infinity,
                              height: 16,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            const SizedBox(height: 8),
                            Skeleton(
                              width: 200,
                              height: 14,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Dialog & Toast
            _buildSection(
              'Dialog & Toast',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Button(
                    text: 'Show Dialog',
                    onPressed: () {
                      AlertDialog.show(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: 'Confirm Action',
                          content: 'Are you sure you want to proceed?',
                          actions: [
                            AlertDialogAction(
                              text: 'Cancel',
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            AlertDialogAction(
                              text: 'Confirm',
                              isPrimary: true,
                              onPressed: () {
                                Navigator.of(context).pop();
                                ToastManager().show('Action confirmed!');
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Button(
                    text: 'Show Toast',
                    variant: ButtonVariant.secondary,
                    onPressed: () {
                      ToastManager().show('This is a toast message!');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.typography.h3,
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}
