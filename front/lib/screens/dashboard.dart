import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/search_column.dart';
import 'company_detail.dart';
import 'offer_detail.dart';

int countOffers(int companyId) {
  return offers.where((offer) => offer.company.id == companyId).length;
}

String offersLabel(int count) {
  return count > 1 ? '$count offres' : '$count offre';
}

List<Card> buildOfferCards(BuildContext context) {
  final sortedOffers = List.of(offers);
  sortedOffers.sort((a, b) => b.lastUpdatedAt.compareTo(a.lastUpdatedAt));

  return [
    for (final offer in sortedOffers)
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
  ];
}

List<Card> buildCompanyCards(BuildContext context) {
  final sortedCompanies = List.of(companies);
  sortedCompanies.sort((a, b) => b.createdAt.compareTo(a.createdAt));

  return [
    for (final company in sortedCompanies)
      Card(
        title: company.name,
        subtitle: company.city ?? 'Ville non renseignée',
        badge: offersLabel(countOffers(company.id)),
        color: green,
        offerCount: countOffers(company.id),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => CompanyDetailPage(company: company),
            ),
          );
        },
      ),
  ];
}

class DashboardPage extends StatelessWidget {
  final VoidCallback onSeeApplications;

  const DashboardPage({super.key, required this.onSeeApplications});

  @override
  Widget build(BuildContext context) {
    final offersColumn = SearchColumn(
      label: 'Offres',
      color: blue,
      cards: buildOfferCards(context),
      badgeOptions: applicationStatuses,
      sortOptions: {
        'Titre (A → Z)': (a, b) =>
            a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        'Entreprise (A → Z)': (a, b) =>
            a.subtitle.toLowerCase().compareTo(b.subtitle.toLowerCase()),
      },
    );

    final companiesColumn = SearchColumn(
      label: 'Entreprises',
      color: green,
      cards: buildCompanyCards(context),
      filterByOfferCount: true,
      sortOptions: {
        'Nom (A → Z)': (a, b) =>
            a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        "Nombre d'offres (décroissant)": (a, b) {
          final byCount = b.offerCount.compareTo(a.offerCount);
          if (byCount != 0) return byCount;
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        },
      },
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
                    crossAxisAlignment: CrossAxisAlignment.start,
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