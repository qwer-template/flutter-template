import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class DialogToastPage extends StatelessWidget {
  const DialogToastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dialog & Toast', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'Modal dialogs and toast notifications for user interactions.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Alert Dialog
            _buildSection(
              context,
              'Alert Dialog',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Button(
                    text: 'Show Alert',
                    onPressed: () {
                      AlertDialog.show(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: 'Alert',
                          content: 'This is an alert dialog.',
                          actions: [
                            AlertDialogAction(
                              text: 'OK',
                              isPrimary: true,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Confirm Dialog
            _buildSection(
              context,
              'Confirm Dialog',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Button(
                    text: 'Show Confirm',
                    variant: ButtonVariant.secondary,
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
                                ToastManager().show('Confirmed!');
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Destructive Dialog
            _buildSection(
              context,
              'Destructive Dialog',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Button(
                    text: 'Show Destructive',
                    variant: ButtonVariant.destructive,
                    onPressed: () {
                      AlertDialog.show(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: 'Delete Account',
                          content:
                              'This action cannot be undone. This will permanently delete your account and remove your data from our servers.',
                          actions: [
                            AlertDialogAction(
                              text: 'Cancel',
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                            AlertDialogAction(
                              text: 'Delete',
                              variant: ButtonVariant.destructive,
                              onPressed: () {
                                Navigator.of(context).pop();
                                ToastManager().show('Account deleted');
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Toast
            _buildSection(
              context,
              'Toast',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Button(
                        text: 'Show Toast',
                        size: ButtonSize.small,
                        onPressed: () {
                          ToastManager().show('This is a toast message!');
                        },
                      ),
                      Button(
                        text: 'Success Toast',
                        size: ButtonSize.small,
                        variant: ButtonVariant.secondary,
                        onPressed: () {
                          ToastManager().show('Operation completed successfully!');
                        },
                      ),
                      Button(
                        text: 'Long Toast',
                        size: ButtonSize.small,
                        variant: ButtonVariant.primaryOutlined,
                        onPressed: () {
                          ToastManager().show(
                            'This is a longer toast message that demonstrates how multi-line text is displayed.',
                            duration: const Duration(seconds: 5),
                          );
                        },
                      ),
                    ],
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
