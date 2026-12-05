import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/company.dart';
import '../models/offer.dart';
import '../rating.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/search_column.dart';
import 'company_detail.dart';
import 'company_form.dart';
import 'offer_detail.dart';
import 'offer_form.dart';

int countOffers(int companyId) {
  return offers.where((offer) => offer.company.id == companyId).length;
}

String offersLabel(int count) {
  return count > 1 ? '$count offres' : '$count offre';
}

int compareByScore(Card a, Card b) {
  final byScore = (b.score ?? 0).compareTo(a.score ?? 0);
  if (byScore != 0) return byScore;
  return a.title.toLowerCase().compareTo(b.title.toLowerCase());
}

class DashboardPage extends StatefulWidget {
  final VoidCallback onSeeApplications;

  const DashboardPage({super.key, required this.onSeeApplications});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Future<void> openOffer(Offer offer) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => OfferDetailPage(offer: offer)),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openCompany(Company company) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CompanyDetailPage(company: company),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openCompanyForm() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const CompanyFormPage()),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openOfferForm() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const OfferFormPage()),
    );
    if (!mounted) return;
    setState(() {});
  }

  List<Card> buildOfferCards() {
    final sortedOffers = List.of(offers);
    sortedOffers.sort((a, b) => b.lastUpdatedAt.compareTo(a.lastUpdatedAt));

    return [
      for (final offer in sortedOffers)
        Card(
          title: offer.title,
          subtitle: offer.company.name,
          badge: offer.application?.status ?? noApplication,
          color: blue,
          score: offerScore(offer),
          onTap: () => openOffer(offer),
        ),
    ];
  }

  List<Card> buildCompanyCards() {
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
          score: companyScore(company),
          onTap: () => openCompany(company),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final offersColumn = SearchColumn(
      label: 'Offres',
      color: blue,
      cards: buildOfferCards(),
      badgeOptions: applicationStatuses,
      sortOptions: {
        'Note (décroissante)': compareByScore,
        'Titre (A → Z)': (a, b) =>
            a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        'Entreprise (A → Z)': (a, b) =>
            a.subtitle.toLowerCase().compareTo(b.subtitle.toLowerCase()),
      },
    );

    final companiesColumn = SearchColumn(
      label: 'Entreprises',
      color: green,
      cards: buildCompanyCards(),
      filterByOfferCount: true,
      sortOptions: {
        'Note (décroissante)': compareByScore,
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
          onPressed: openCompanyForm,
          child: const Text('Ajouter une entreprise'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: blue),
          onPressed: openOfferForm,
          child: const Text('Ajouter une offre'),
        ),
        OutlinedButton(
          onPressed: widget.onSeeApplications,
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