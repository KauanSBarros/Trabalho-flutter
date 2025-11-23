import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar'), backgroundColor: primary),
      body: const Center(
          child: Text('Tela de cadastro (simulada). Volte ao login.')),
    );
  }
}
