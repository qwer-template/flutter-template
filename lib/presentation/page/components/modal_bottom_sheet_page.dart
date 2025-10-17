import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class ModalBottomSheetPage extends StatelessWidget {
  const ModalBottomSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Modal Bottom Sheet', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'A modal overlay that slides up from the bottom.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic Bottom Sheet
            _buildSection(
              context,
              'Basic Bottom Sheet',
              Button(
                text: 'Show Basic Bottom Sheet',
                onPressed: () {
                  ModalBottomSheet.show(
                    context: context,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Bottom Sheet',
                            style: context.typography.h3,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'This is a basic bottom sheet with drag handle.',
                            style: context.typography.body1,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          Button(
                            text: 'Close',
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Bottom Sheet with List
            _buildSection(
              context,
              'Bottom Sheet with List',
              Button(
                text: 'Show Options',
                variant: ButtonVariant.secondary,
                onPressed: () {
                  ModalBottomSheet.show(
                    context: context,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Choose an option',
                            style: context.typography.h3,
                          ),
                          const SizedBox(height: 16),
                          ...[
                            'Option 1',
                            'Option 2',
                            'Option 3',
                            'Option 4'
                          ].map(
                            (option) => GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                                ToastManager().show('Selected: $option');
                              },
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                child: Text(
                                  option,
                                  style: context.typography.body1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Bottom Sheet without Drag Handle
            _buildSection(
              context,
              'Without Drag Handle',
              Button(
                text: 'Show Without Handle',
                variant: ButtonVariant.primaryOutlined,
                onPressed: () {
                  ModalBottomSheet.show(
                    context: context,
                    showDragHandle: false,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'No Drag Handle',
                            style: context.typography.h3,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'This bottom sheet has no drag handle.',
                            style: context.typography.body1,
                          ),
                          const SizedBox(height: 24),
                          Button(
                            text: 'Close',
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Non-dismissible Bottom Sheet
            _buildSection(
              context,
              'Non-dismissible',
              Button(
                text: 'Show Non-dismissible',
                variant: ButtonVariant.destructive,
                onPressed: () {
                  ModalBottomSheet.show(
                    context: context,
                    isDismissible: false,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Confirmation Required',
                            style: context.typography.h3,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'You must press a button to dismiss this sheet.',
                            style: context.typography.body1,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              Expanded(
                                child: Button(
                                  text: 'Cancel',
                                  variant: ButtonVariant.secondaryOutlined,
                                  onPressed: () => Navigator.of(context).pop(),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Button(
                                  text: 'Confirm',
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    ToastManager().show('Confirmed!');
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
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
