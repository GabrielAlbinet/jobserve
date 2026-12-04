import 'package:material_ui/material_ui.dart' hide Card;
import '../fake_data/example_data.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/search_column.dart';

int countOffers(int companyId) {
  return offers.where((offer) => offer.company.id == companyId).length;
}

String offersLabel(int count) {
  if (count > 1) {
    return '$count offres';
  }
  return '$count offre';
}

List<Card> buildOfferCards() {
  final cards = <Card>[];
  for (final offer in offers) {
    cards.add(
      Card(
        title: offer.title,
        subtitle: offer.company.name,
        badge: offer.application?.status ?? 'Pas de candidature',
        color: blue,
      ),
    );
  }
  return cards;
}

List<Card> buildCompanyCards() {
  final cards = <Card>[];
  for (final company in companies) {
    final count = countOffers(company.id);
    cards.add(
      Card(
        title: company.name,
        subtitle: company.city ?? 'Ville non renseignée',
        badge: offersLabel(count),
        color: green,
      ),
    );
  }
  return cards;
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final offersColumn = SearchColumn(
      label: 'Offres',
      color: blue,
      cards: buildOfferCards(),
    );
    final companiesColumn = SearchColumn(
      label: 'Entreprises',
      color: green,
      cards: buildCompanyCards(),
    );

    return Container(
      padding: const EdgeInsets.all(margin),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 800) {
            return Row(
              children: [
                Expanded(child: offersColumn),
                const SizedBox(width: margin),
                Expanded(child: companiesColumn),
              ],
            );
          }
          return Column(
            children: [
              Expanded(child: offersColumn),
              const SizedBox(height: margin),
              Expanded(child: companiesColumn),
            ],
          );
        },
      ),
    );
  }
}