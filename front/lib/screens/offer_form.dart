import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/company.dart';
import '../models/offer.dart';
import '../style_constants.dart';

class OfferFormPage extends StatefulWidget {
  const OfferFormPage({super.key});

  @override
  State<OfferFormPage> createState() => _OfferFormPageState();
}

class _OfferFormPageState extends State<OfferFormPage> {
  final titleController = TextEditingController();
  Company? selectedCompany;
  bool isSpeculative = false;
  bool hasConnection = false;
  bool hasCorrectDiplomaLevel = false;
  bool gotJobInterview = false;

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  int nextOfferId() {
    return offers.map((offer) => offer.id).fold<int>(0, max) + 1;
  }

  void save() {
    final company = selectedCompany;
    if (company == null) return;

    final now = DateTime.now();
    offers.add(
      Offer(
        id: nextOfferId(),
        title: titleController.text.trim(),
        company: company,
        rating: 5,
        probability: 1,
        isSpeculative: isSpeculative,
        hasConnection: hasConnection,
        hasCorrectDiplomaLevel: hasCorrectDiplomaLevel,
        gotJobInterview: gotJobInterview,
        createdAt: now,
        lastUpdatedAt: now,
      ),
    );

    Navigator.of(context).pop();
  }

  Widget buildSwitch(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      value: value,
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final canSave =
        titleController.text.trim().isNotEmpty && selectedCompany != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Ajouter une offre')),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          TextField(
            controller: titleController,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: "Titre de l'offre",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<Company>(
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Entreprise',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final company in companies)
                DropdownMenuItem(value: company, child: Text(company.name)),
            ],
            onChanged: (company) {
              setState(() {
                selectedCompany = company;
              });
            },
          ),
          const SizedBox(height: 8),
          buildSwitch(
            'Offre spontanée',
            isSpeculative,
            (value) => setState(() => isSpeculative = value),
          ),
          buildSwitch(
            "Contact dans l'entreprise",
            hasConnection,
            (value) => setState(() => hasConnection = value),
          ),
          buildSwitch(
            'Niveau de diplôme adapté',
            hasCorrectDiplomaLevel,
            (value) => setState(() => hasCorrectDiplomaLevel = value),
          ),
          buildSwitch(
            'Entretien obtenu',
            gotJobInterview,
            (value) => setState(() => gotJobInterview = value),
          ),
          const SizedBox(height: margin),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: blue),
              onPressed: canSave ? save : null,
              child: const Text('Enregistrer'),
            ),
          ),
        ],
      ),
    );
  }
}