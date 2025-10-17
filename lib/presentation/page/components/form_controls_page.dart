import 'package:flutter/widgets.dart' hide Text, Switch;
import 'package:qwer_template/presentation/theme/theme.dart';
import 'package:qwer_template/presentation/ui/widgets/widgets.dart';

class FormControlsPage extends StatefulWidget {
  const FormControlsPage({super.key});

  @override
  State<FormControlsPage> createState() => _FormControlsPageState();
}

class _FormControlsPageState extends State<FormControlsPage> {
  bool _checkbox1 = false;
  bool _checkbox2 = true;
  bool _checkbox3 = false;

  bool _switch1 = false;
  bool _switch2 = true;

  String _radioValue = 'option1';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Form Controls', style: context.typography.h1),
            const SizedBox(height: 8),
            Text(
              'A set of checkboxes, radio buttons, and switches.',
              style: context.typography.body1.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Checkbox
            _buildSection(
              context,
              'Checkbox',
              Column(
                children: [
                  _buildCheckboxRow(
                    context,
                    'Accept terms and conditions',
                    _checkbox1,
                    (value) => setState(() => _checkbox1 = value),
                  ),
                  const SizedBox(height: 12),
                  _buildCheckboxRow(
                    context,
                    'Receive notifications',
                    _checkbox2,
                    (value) => setState(() => _checkbox2 = value),
                  ),
                  const SizedBox(height: 12),
                  _buildCheckboxRow(
                    context,
                    'Disabled checkbox',
                    _checkbox3,
                    null,
                    enabled: false,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Switch
            _buildSection(
              context,
              'Switch',
              Column(
                children: [
                  _buildSwitchRow(
                    context,
                    'Enable notifications',
                    _switch1,
                    (value) => setState(() => _switch1 = value),
                  ),
                  const SizedBox(height: 12),
                  _buildSwitchRow(
                    context,
                    'Dark mode',
                    _switch2,
                    (value) => setState(() => _switch2 = value),
                  ),
                  const SizedBox(height: 12),
                  _buildSwitchRow(
                    context,
                    'Disabled switch',
                    false,
                    null,
                    enabled: false,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Radio Button
            _buildSection(
              context,
              'Radio Button',
              Column(
                children: [
                  _buildRadioRow(
                    context,
                    'Option 1',
                    'option1',
                    _radioValue,
                    (value) => setState(() => _radioValue = value!),
                  ),
                  const SizedBox(height: 12),
                  _buildRadioRow(
                    context,
                    'Option 2',
                    'option2',
                    _radioValue,
                    (value) => setState(() => _radioValue = value!),
                  ),
                  const SizedBox(height: 12),
                  _buildRadioRow(
                    context,
                    'Option 3',
                    'option3',
                    _radioValue,
                    (value) => setState(() => _radioValue = value!),
                  ),
                  const SizedBox(height: 12),
                  _buildRadioRow(
                    context,
                    'Disabled option',
                    'option4',
                    _radioValue,
                    null,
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

  Widget _buildCheckboxRow(
    BuildContext context,
    String label,
    bool value,
    ValueChanged<bool>? onChanged, {
    bool enabled = true,
  }) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: enabled ? onChanged : null,
          enabled: enabled,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: context.typography.body1.copyWith(
            color: enabled ? context.colors.text : context.colors.textDisabled,
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchRow(
    BuildContext context,
    String label,
    bool value,
    ValueChanged<bool>? onChanged, {
    bool enabled = true,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: context.typography.body1.copyWith(
            color: enabled ? context.colors.text : context.colors.textDisabled,
          ),
        ),
        Switch(
          value: value,
          onChanged: enabled ? onChanged : null,
          enabled: enabled,
        ),
      ],
    );
  }

  Widget _buildRadioRow(
    BuildContext context,
    String label,
    String value,
    String groupValue,
    ValueChanged<String?>? onChanged, {
    bool enabled = true,
  }) {
    return Row(
      children: [
        RadioButton<String>(
          value: value,
          groupValue: groupValue,
          onChanged: enabled ? onChanged : null,
          enabled: enabled,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: context.typography.body1.copyWith(
            color: enabled ? context.colors.text : context.colors.textDisabled,
          ),
        ),
      ],
    );
  }
}
