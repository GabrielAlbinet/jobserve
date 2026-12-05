import 'package:material_ui/material_ui.dart';

String? requiredError(bool submitted, TextEditingController controller) {
  if (submitted && controller.text.trim().isEmpty) return 'Champ obligatoire';
  return null;
}

String? emailError(bool submitted, TextEditingController controller) {
  final required = requiredError(submitted, controller);
  if (required != null) return required;
  if (submitted && !controller.text.contains('@')) return 'E-mail invalide';
  return null;
}

class AuthField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;

  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    this.errorText,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        errorText: errorText,
        border: const OutlineInputBorder(),
      ),
    );
  }
}