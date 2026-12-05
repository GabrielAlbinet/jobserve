import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/offer.dart';
import '../style_constants.dart';
import 'offer_detail.dart';

class ApplicationFormPage extends StatefulWidget {
  const ApplicationFormPage({super.key});

  @override
  State<ApplicationFormPage> createState() => _ApplicationFormPageState();
}

class _ApplicationFormPageState extends State<ApplicationFormPage> {
  final availableOffers = offers.where((offer) => offer.application == null).toList();
  final statuses = applicationStatuses.where((status) => status != noApplication).toList();

  Offer? selectedOffer;
  DateTime appliedForAt = DateTime.now();
  String status = 'Postulé';

  int nextApplicationId() {
    final ids = [
      for (final offer in offers)
        if (offer.application != null) offer.application!.id,
    ];
    return ids.fold<int>(0, max) + 1;
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: appliedForAt,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        appliedForAt = picked;
      });
    }
  }

  void save() {
    final offer = selectedOffer;
    if (offer == null) return;

    final now = DateTime.now();
    offer.application = Application(
      id: nextApplicationId(),
      status: status,
      appliedForAt: appliedForAt,
      createdAt: now,
      lastUpdatedAt: now,
    );
    offer.lastUpdatedAt = now;

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Ajouter une candidature')),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          if (availableOffers.isEmpty)
            const Text('Toutes les offres ont déjà une candidature.')
          else
            DropdownButtonFormField<Offer>(
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Offre',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final offer in availableOffers)
                  DropdownMenuItem(
                    value: offer,
                    child: Text('${offer.title} · ${offer.company.name}'),
                  ),
              ],
              onChanged: (offer) {
                setState(() {
                  selectedOffer = offer;
                });
              },
            ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: pickDate,
              icon: const Icon(Icons.calendar_today),
              label: Text("Date d'envoi : ${formatDate(appliedForAt)}"),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: status,
            decoration: const InputDecoration(
              labelText: 'Statut',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final option in statuses)
                DropdownMenuItem(value: option, child: Text(option)),
            ],
            onChanged: (option) {
              if (option != null) {
                setState(() {
                  status = option;
                });
              }
            },
          ),
          const SizedBox(height: margin),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: blue),
              onPressed: selectedOffer == null ? null : save,
              child: const Text('Enregistrer'),
            ),
          ),
        ],
      ),
    );
  }
}