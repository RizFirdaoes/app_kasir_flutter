import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:app_kasir/colors.dart';
import 'package:app_kasir/components/components.dart';
import 'package:app_kasir/pages/main.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isAccept = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(appBar: AppBar(title: Text('Daftar'))),
    );
  }
}
