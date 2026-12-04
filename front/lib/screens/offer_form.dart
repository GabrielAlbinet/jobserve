import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/company.dart';
import '../models/offer.dart';
import '../style_constants.dart';
import '../widgets/rating_slider.dart';

class OfferFormPage extends StatefulWidget {
  final Offer? offer;

  const OfferFormPage({super.key, this.offer});

  @override
  State<OfferFormPage> createState() => _OfferFormPageState();
}

class _OfferFormPageState extends State<OfferFormPage> {
  late final TextEditingController titleController;
  Company? selectedCompany;
  late int rating;
  late bool isSpeculative;
  late bool hasConnection;
  late bool hasCorrectDiplomaLevel;
  late bool gotJobInterview;

  @override
  void initState() {
    super.initState();
    final offer = widget.offer;
    titleController = TextEditingController(text: offer?.title);
    selectedCompany = offer?.company;
    rating = offer?.rating ?? 5;
    isSpeculative = offer?.isSpeculative ?? false;
    hasConnection = offer?.hasConnection ?? false;
    hasCorrectDiplomaLevel = offer?.hasCorrectDiplomaLevel ?? false;
    gotJobInterview = offer?.gotJobInterview ?? false;
  }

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

    final title = titleController.text.trim();
    final now = DateTime.now();
    final existing = widget.offer;

    if (existing == null) {
      offers.add(
        Offer(
          id: nextOfferId(),
          title: title,
          company: company,
          rating: rating,
          probability: 1,
          isSpeculative: isSpeculative,
          hasConnection: hasConnection,
          hasCorrectDiplomaLevel: hasCorrectDiplomaLevel,
          gotJobInterview: gotJobInterview,
          createdAt: now,
          lastUpdatedAt: now,
        ),
      );
    } else {
      existing.title = title;
      existing.company = company;
      existing.rating = rating;
      existing.isSpeculative = isSpeculative;
      existing.hasConnection = hasConnection;
      existing.hasCorrectDiplomaLevel = hasCorrectDiplomaLevel;
      existing.gotJobInterview = gotJobInterview;
      existing.lastUpdatedAt = now;
    }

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
      appBar: AppBar(
        title: Text(
          widget.offer == null ? 'Ajouter une offre' : "Modifier l'offre",
        ),
      ),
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
            initialValue: selectedCompany,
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
          const SizedBox(height: 16),
          RatingSlider(
            value: rating,
            color: blue,
            onChanged: (value) => setState(() => rating = value),
          ),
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