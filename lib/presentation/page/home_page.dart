import 'package:flutter/widgets.dart' hide Text;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/button.dart';
import 'package:qwer_template/presentation/ui/widgets/text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Button Examples', style: context.typography.h2),
            const SizedBox(height: 24),
            Button(
              text: 'Primary Button',
              variant: ButtonVariant.primary,
              onPressed: () {
              },
            ),
            const SizedBox(height: 16),
            Button(
              text: 'Secondary Outlined',
              variant: ButtonVariant.secondaryOutlined,
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            Button(
              text: 'Destructive',
              variant: ButtonVariant.destructive,
              size: ButtonSize.large,
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            Button(
              text: 'With Icon',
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
            const SizedBox(height: 16),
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
    );
  }
}
