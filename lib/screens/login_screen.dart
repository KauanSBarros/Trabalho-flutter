import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  void _login() {
    // Simula login e vai para o calendário
    Navigator.pushReplacementNamed(context, '/calendar');
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    // Left card info with your data
    final leftCard = Container(
      width: 260,
      height: 420,
      margin: const EdgeInsets.only(right: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Bem Vindo, Kauan!',
              style: TextStyle(
                  color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          const Text('MEU RA: 5160965',
              style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );

    Widget buildForm(Color primaryColor) {
      return Container(
        width: 320,
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.95),
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ícone/topo
            Image.asset('assets/images/mock.png',
                height: 48, width: 48, fit: BoxFit.contain),
            const SizedBox(height: 12),
            TextField(
              controller: _emailCtrl,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Email',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Senha',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _login,
              child: const Text('Entrar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: primaryColor,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/register'),
              child: const Text('Não é cadastrado? Cadastre-se',
                  style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      );
    }

    Widget buildRegisterCard(Color primaryColor) {
      return Container(
        width: 320,
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.95),
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          const SizedBox(height: 18),
          const Text('Cadastrar',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'email',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            obscureText: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Senha',
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cadastrar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: primaryColor,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ]),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 1000) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    leftCard,
                    buildForm(primary),
                    const SizedBox(width: 20),
                    buildRegisterCard(primary),
                  ],
                );
              } else {
                return Column(
                  children: [
                    leftCard,
                    const SizedBox(height: 20),
                    buildForm(primary),
                    const SizedBox(height: 16),
                    buildRegisterCard(primary),
                  ],
                );
              }
            }),
          ),
        ),
      ),
    );
  }
}
