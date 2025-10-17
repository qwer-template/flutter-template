import 'package:flutter/widgets.dart' hide Text, Slider;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class SliderPage extends StatefulWidget {
  const SliderPage({super.key});

  @override
  State<SliderPage> createState() => _SliderPageState();
}

class _SliderPageState extends State<SliderPage> {
  double _basicValue = 0.5;
  double _rangeValue = 25.0;
  double _stepValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Slider', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'An input where the user selects a value from within a given range.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Basic
            _buildSection(
              context,
              'Basic',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Slider(
                    value: _basicValue,
                    onChanged: (value) {
                      setState(() {
                        _basicValue = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Value: ${(_basicValue * 100).toInt()}%',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // With Range
            _buildSection(
              context,
              'With Range',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Slider(
                    value: _rangeValue,
                    min: 0,
                    max: 100,
                    onChanged: (value) {
                      setState(() {
                        _rangeValue = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Value: ${_rangeValue.toInt()} (Range: 0-100)',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // With Steps
            _buildSection(
              context,
              'With Steps',
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Slider(
                    value: _stepValue,
                    divisions: 4,
                    onChanged: (value) {
                      setState(() {
                        _stepValue = value;
                      });
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Value: $_stepValue (Steps: 0.0, 0.25, 0.5, 0.75, 1.0)',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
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
                  Slider(
                    value: 0.7,
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enabled',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Slider(
                    value: 0.3,
                    enabled: false,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Disabled',
                    style: context.typography.body2.copyWith(
                      color: context.colors.textDisabled,
                    ),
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
