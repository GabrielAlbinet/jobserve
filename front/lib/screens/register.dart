import 'package:material_ui/material_ui.dart';

import '../style_constants.dart';
import '../widgets/auth_field.dart';
import 'login.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const RegisterPage({super.key, required this.onAuthenticated});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool submitted = false;

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void refresh(String value) {
    setState(() {});
  }

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginPage(onAuthenticated: widget.onAuthenticated),
      ),
    );
  }

  void submit() {
    setState(() => submitted = true);
    if (requiredError(submitted, firstnameController) == null &&
        requiredError(submitted, lastnameController) == null &&
        requiredError(submitted, usernameController) == null &&
        emailError(submitted, emailController) == null &&
        requiredError(submitted, passwordController) == null) {
      openLogin();
    }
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
                  'Inscription',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),
                SizedBox(height: margin),
                AuthField(
                  label: 'Prénom',
                  controller: firstnameController,
                  errorText: requiredError(submitted, firstnameController),
                  onChanged: refresh,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: 'Nom',
                  controller: lastnameController,
                  errorText: requiredError(submitted, lastnameController),
                  onChanged: refresh,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: "Nom d'utilisateur",
                  controller: usernameController,
                  errorText: requiredError(submitted, usernameController),
                  onChanged: refresh,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: 'E-mail',
                  controller: emailController,
                  errorText: emailError(submitted, emailController),
                  onChanged: refresh,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: 'Mot de passe',
                  controller: passwordController,
                  errorText: requiredError(submitted, passwordController),
                  onChanged: refresh,
                  obscureText: true,
                ),
                SizedBox(height: margin),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: green),
                  onPressed: submit,
                  child: const Text("S'inscrire"),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: openLogin,
                  child: Text(
                    'Déjà un compte ? Se connecter',
                    style: TextStyle(color: blue),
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