import 'package:material_ui/material_ui.dart';

import '../style_constants.dart';
import '../widgets/auth_field.dart';
import 'register.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const LoginPage({super.key, required this.onAuthenticated});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void openRegister() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RegisterPage(onAuthenticated: widget.onAuthenticated),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(margin),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Connexion',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: blue,
                  ),
                ),
                SizedBox(height: margin),
                AuthField(
                  label: 'E-mail',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: 'Mot de passe',
                  controller: passwordController,
                  obscureText: true,
                ),
                SizedBox(height: margin),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: blue),
                  onPressed: widget.onAuthenticated,
                  child: const Text('Se connecter'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: openRegister,
                  child: Text(
                    "Pas de compte ? S'inscrire",
                    style: TextStyle(color: green),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}