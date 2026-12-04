import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/company.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/info.dart';
import 'offer_detail.dart';

class CompanyDetailPage extends StatelessWidget {
  final Company company;

  const CompanyDetailPage({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    final companyOffers = offers
        .where((offer) => offer.company.id == company.id)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(company.name)),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          Info(label: 'Nom', value: company.name),
          Info(label: 'Ville', value: company.city ?? 'Ville non renseignée'),
          Info(label: 'Entreprise créée le', value: formatDate(company.createdAt)),
          Info(label: "Nombre d'offres", value: '${companyOffers.length}'),
          const SizedBox(height: margin),
          const Text(
            'Offres',
            style: TextStyle(color: blue, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (companyOffers.isEmpty) const Text('Aucune offre pour cette entreprise.'),
          for (final offer in companyOffers)
            Card(
              title: offer.title,
              subtitle: offer.company.name,
              badge: offer.application?.status ?? noApplication,
              color: blue,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => OfferDetailPage(offer: offer),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}