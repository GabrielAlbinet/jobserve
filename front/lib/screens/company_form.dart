import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/company.dart';
import '../style_constants.dart';

class CompanyFormPage extends StatefulWidget {
  const CompanyFormPage({super.key});

  @override
  State<CompanyFormPage> createState() => _CompanyFormPageState();
}

class _CompanyFormPageState extends State<CompanyFormPage> {
  final nameController = TextEditingController();
  final cityController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    cityController.dispose();
    super.dispose();
  }

  int nextCompanyId() {
    return companies.map((company) => company.id).fold<int>(0, max) + 1;
  }

  void save() {
    final city = cityController.text.trim();

    companies.add(
      Company(
        id: nextCompanyId(),
        name: nameController.text.trim(),
        city: city.isEmpty ? null : city,
        createdAt: DateTime.now(),
      ),
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final canSave = nameController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Ajouter une entreprise')),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          TextField(
            controller: nameController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Nom',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: cityController,
            decoration: const InputDecoration(
              labelText: 'Ville (facultatif)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: margin),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: green),
              onPressed: canSave ? save : null,
              child: const Text('Enregistrer'),
            ),
          ),
        ],
      ),
    );
  }
}