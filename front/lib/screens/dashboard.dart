import 'package:material_ui/material_ui.dart' hide Card;
import '../fake_data/example_data.dart';
import '../models/application.dart';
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
  final sortedOffers = List.of(offers);
  sortedOffers.sort((a, b) => b.lastUpdatedAt.compareTo(a.lastUpdatedAt));

  final cards = <Card>[];
  for (final offer in sortedOffers) {
    cards.add(
      Card(
        title: offer.title,
        subtitle: offer.company.name,
        badge: offer.application?.status ?? noApplication,
        color: blue,
      ),
    );
  }
  return cards;
}

List<Card> buildCompanyCards() {
  final sortedCompanies = List.of(companies);
  sortedCompanies.sort((a, b) => b.createdAt.compareTo(a.createdAt));

  final cards = <Card>[];
  for (final company in sortedCompanies) {
    final count = countOffers(company.id);
    cards.add(
      Card(
        title: company.name,
        subtitle: company.city ?? 'Ville non renseignée',
        badge: offersLabel(count),
        color: green,
        offerCount: count,
      ),
    );
  }
  return cards;
}

class DashboardPage extends StatelessWidget {
  final VoidCallback onSeeApplications;

  const DashboardPage({super.key, required this.onSeeApplications});

  @override
  Widget build(BuildContext context) {
    final offersColumn = SearchColumn(
      label: 'Offres',
      color: blue,
      cards: buildOfferCards(),
      badgeOptions: applicationStatuses,
    );
    final companiesColumn = SearchColumn(
      label: 'Entreprises',
      color: green,
      cards: buildCompanyCards(),
      filterByOfferCount: true,
    );

    final buttons = Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: green),
          onPressed: () {},
          child: const Text('Ajouter une entreprise'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: blue),
          onPressed: () {},
          child: const Text('Ajouter une offre'),
        ),
        OutlinedButton(
          onPressed: onSeeApplications,
          child: const Text('Voir les candidatures'),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buttons,
          const SizedBox(height: margin),
          Expanded(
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
          ),
        ],
      ),
    );
  }
}