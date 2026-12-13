import 'package:material_ui/material_ui.dart';

import 'pages/login.dart';

import 'package:app_kasir/themes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes.light,
      home: LoginPage(),
    );
  }
}
