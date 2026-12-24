import 'package:app_kasir/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';

import 'pages/login.dart';

import 'package:app_kasir/themes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MainApp(),
    ),
  );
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
