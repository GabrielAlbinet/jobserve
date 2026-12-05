import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/company.dart';
import '../style_constants.dart';

class CompanyFormPage extends StatefulWidget {
  final Company? company;

  const CompanyFormPage({super.key, this.company});

  @override
  State<CompanyFormPage> createState() => _CompanyFormPageState();
}

class _CompanyFormPageState extends State<CompanyFormPage> {
  late final TextEditingController nameController;
  late final TextEditingController cityController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.company?.name);
    cityController = TextEditingController(text: widget.company?.city);
  }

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
    final name = nameController.text.trim();
    final city = cityController.text.trim().isEmpty
        ? null
        : cityController.text.trim();
    final existing = widget.company;

    if (existing == null) {
      companies.add(
        Company(
          id: nextCompanyId(),
          name: name,
          city: city,
          createdAt: DateTime.now(),
        ),
      );
    } else {
      existing.name = name;
      existing.city = city;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final canSave = nameController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.company == null
              ? 'Ajouter une entreprise'
              : "Modifier l'entreprise",
        ),
      ),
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