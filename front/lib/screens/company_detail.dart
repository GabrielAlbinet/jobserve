import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/company.dart';
import '../models/offer.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/info.dart';
import 'company_form.dart';
import 'offer_detail.dart';

class CompanyDetailPage extends StatefulWidget {
  final Company company;

  const CompanyDetailPage({super.key, required this.company});

  @override
  State<CompanyDetailPage> createState() => _CompanyDetailPageState();
}

class _CompanyDetailPageState extends State<CompanyDetailPage> {
  Future<void> edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CompanyFormPage(company: widget.company),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openOffer(Offer offer) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => OfferDetailPage(offer: offer)),
    );
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final company = widget.company;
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
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: green),
              onPressed: edit,
              child: const Text("Modifier l'entreprise"),
            ),
          ),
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
              onTap: () => openOffer(offer),
            ),
        ],
      ),
    );
  }
}