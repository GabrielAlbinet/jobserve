import 'package:material_ui/material_ui.dart' hide Card;
import 'fake_data/example_data.dart';
import 'style_constants.dart';
import 'widgets/card.dart';

void main() {
  final offer = offers[1];
  final company = companies[1];
  final count = offers.where((o) => o.company.id == company.id).length;

  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: const EdgeInsets.all(margin),
          children: [
            Card(
              title: offer.title,
              subtitle: offer.company.name,
              badge: offer.application?.status ?? 'Pas de candidature',
              color: blue,
            ),
            Card(
              title: company.name,
              subtitle: company.city ?? 'Ville non renseignée',
              badge: '$count offre${count > 1 ? 's' : ''}',
              color: green,
            ),
            Card(
              title: companies[3].name,
              subtitle: companies[3].city ?? 'Ville non renseignée',
              badge: '0 offre',
              color: green,
            ),
          ],
        ),
      ),
    ),
  );
}