import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const OnYourLeftApp());
}

class OnYourLeftApp extends StatelessWidget {
  const OnYourLeftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'onyourleft',
      home: Scaffold(
        body: Center(child: Text('onyourleft')),
      ),
    );
  }
}
