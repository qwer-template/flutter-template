import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class SnackbarPage extends StatelessWidget {
  const SnackbarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: context.colors.background,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Snackbar', style: context.typography.h1),
                const SizedBox(height: 8),
                Text(
                  'Brief messages with optional actions.',
                  style: context.typography.body1.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),

                // Basic Snackbar
                _buildSection(
                  context,
                  'Basic Snackbar',
                  Button(
                    text: 'Show Basic Snackbar',
                    onPressed: () {
                      SnackbarManager().show('This is a basic snackbar!');
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Snackbar with Action
                _buildSection(
                  context,
                  'Snackbar with Action',
                  Button(
                    text: 'Show with Action',
                    variant: ButtonVariant.secondary,
                    onPressed: () {
                      SnackbarManager().show(
                        'Item deleted',
                        actionLabel: 'UNDO',
                        onAction: () {
                          ToastManager().show('Undo clicked!');
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Long Duration
                _buildSection(
                  context,
                  'Long Duration (8 seconds)',
                  Button(
                    text: 'Show Long Snackbar',
                    variant: ButtonVariant.primaryOutlined,
                    onPressed: () {
                      SnackbarManager().show(
                        'This snackbar will stay for 8 seconds',
                        duration: const Duration(seconds: 8),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Success Message
                _buildSection(
                  context,
                  'Success Message',
                  Button(
                    text: 'Show Success',
                    variant: ButtonVariant.secondary,
                    onPressed: () {
                      SnackbarManager().show(
                        'Operation completed successfully!',
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Error Message
                _buildSection(
                  context,
                  'Error Message with Action',
                  Button(
                    text: 'Show Error',
                    variant: ButtonVariant.destructive,
                    onPressed: () {
                      SnackbarManager().show(
                        'Failed to save changes',
                        actionLabel: 'RETRY',
                        onAction: () {
                          ToastManager().show('Retrying...');
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // Multiple Actions
                _buildSection(
                  context,
                  'Show Multiple Snackbars',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Click multiple times to queue snackbars',
                        style: context.typography.body2.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Button(
                            text: 'Message 1',
                            size: ButtonSize.small,
                            onPressed: () {
                              SnackbarManager().show('First message');
                            },
                          ),
                          Button(
                            text: 'Message 2',
                            size: ButtonSize.small,
                            onPressed: () {
                              SnackbarManager().show('Second message');
                            },
                          ),
                          Button(
                            text: 'Message 3',
                            size: ButtonSize.small,
                            onPressed: () {
                              SnackbarManager().show('Third message');
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Comparison with Toast
                _buildSection(
                  context,
                  'Snackbar vs Toast',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Snackbar: For actions and important info',
                        style: context.typography.body2,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Toast: For simple notifications',
                        style: context.typography.body2,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Button(
                              text: 'Snackbar',
                              size: ButtonSize.small,
                              onPressed: () {
                                SnackbarManager().show(
                                  'Snackbar message',
                                  actionLabel: 'ACTION',
                                  onAction: () {},
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Button(
                              text: 'Toast',
                              size: ButtonSize.small,
                              variant: ButtonVariant.secondary,
                              onPressed: () {
                                ToastManager().show('Toast message');
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Snackbar overlay
        const Snackbar(),
      ],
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
