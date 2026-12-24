import 'package:material_ui/material_ui.dart';

class AccentOption {
  const AccentOption({
    required this.id,
    required this.label,
    required this.color,
  });

  final String id;
  final String label;
  final Color color;
}

const accentOptions = <AccentOption>[
  AccentOption(id: 'mint', label: 'Mint', color: Color(0xFF3DDC97)),
  AccentOption(id: 'yellow', label: 'Yellow', color: Color(0xFFFFE14A)),
  AccentOption(id: 'sky', label: 'Sky', color: Color(0xFF4DA3FF)),
  AccentOption(id: 'teal', label: 'Teal', color: Color(0xFF2EC4B6)),
  AccentOption(id: 'ice', label: 'Ice', color: Color(0xFF7DD3FC)),
];

const defaultAccent = Color(0xFF3DDC97);
const darkBackground = Color(0xFF0B0B0D);
const darkCard = Color(0xFF16161A);

Color? parseHexColor(String raw) {
  final cleaned = raw.trim().replaceFirst('#', '');
  if (cleaned.length != 6) {
    return null;
  }
  final value = int.tryParse(cleaned, radix: 16);
  if (value == null) {
    return null;
  }
  return Color(0xFF000000 | value);
}

String colorToHex(Color color) {
  final value =
      color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();
  return '#$value';
}

String mapLineColor(Color color) => colorToHex(color);
