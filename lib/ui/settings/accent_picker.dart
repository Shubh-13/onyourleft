import 'package:material_ui/material_ui.dart';

import '../theme/accent.dart';

class AccentPicker extends StatefulWidget {
  const AccentPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Color selected;
  final ValueChanged<Color> onChanged;

  @override
  State<AccentPicker> createState() => _AccentPickerState();
}

class _AccentPickerState extends State<AccentPicker> {
  late final TextEditingController _hexController;
  String? _hexError;

  @override
  void initState() {
    super.initState();
    _hexController = TextEditingController(text: colorToHex(widget.selected));
  }

  @override
  void didUpdateWidget(covariant AccentPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _hexController.text = colorToHex(widget.selected);
    }
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Accent', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final option in accentOptions)
              ChoiceChip(
                label: Text(option.label),
                selected: option.color == widget.selected,
                onSelected: (_) => widget.onChanged(option.color),
                avatar: CircleAvatar(backgroundColor: option.color, radius: 8),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _hexController,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            labelText: 'Custom hex',
            hintText: '#3DDC97',
            errorText: _hexError,
            filled: true,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: CircleAvatar(backgroundColor: widget.selected, radius: 10),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onSubmitted: _applyHex,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => _applyHex(_hexController.text),
            child: const Text('Apply hex'),
          ),
        ),
      ],
    );
  }

  void _applyHex(String raw) {
    final parsed = parseHexColor(raw);
    if (parsed == null) {
      setState(() => _hexError = 'Use a hex like #3DDC97');
      return;
    }
    setState(() => _hexError = null);
    widget.onChanged(parsed);
  }
}
