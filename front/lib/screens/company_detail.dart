import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/company.dart';
import '../models/offer.dart';
import '../rating.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import '../widgets/confirmation.dart';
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
  List<Offer> companyOffers() {
    return offers
        .where((offer) => offer.company.id == widget.company.id)
        .toList();
  }

  Future<void> edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CompanyFormPage(company: widget.company),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> delete() async {
    final count = companyOffers().length;
    final message = count == 0
        ? 'Cette action est définitive.'
        : count == 1
            ? 'Son offre et sa candidature éventuelle seront aussi supprimées. Cette action est définitive.'
            : 'Ses $count offres et leurs candidatures éventuelles seront aussi supprimées. Cette action est définitive.';

    final confirmed = await confirmDeletion(
      context,
      title: 'Supprimer ${widget.company.name} ?',
      message: message,
    );
    if (!confirmed) return;

    offers.removeWhere((offer) => offer.company.id == widget.company.id);
    companies.remove(widget.company);

    if (!mounted) return;
    Navigator.of(context).pop();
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
    final offersOfCompany = companyOffers();
    final score = companyScore(company);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(company.name)),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          Info(label: 'Nom', value: company.name),
          Info(label: 'Ville', value: company.city ?? 'Ville non renseignée'),
          Info(
            label: 'Note (meilleure offre)',
            value: score == null ? '—' : '$score / 10',
          ),
          Info(label: 'Entreprise créée le', value: formatDate(company.createdAt)),
          Info(label: "Nombre d'offres", value: '${offersOfCompany.length}'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: green),
                onPressed: edit,
                child: const Text("Modifier l'entreprise"),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                ),
                onPressed: delete,
                child: const Text("Supprimer l'entreprise"),
              ),
            ],
          ),
          const SizedBox(height: margin),
          const Text(
            'Offres',
            style: TextStyle(color: blue, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (offersOfCompany.isEmpty) const Text('Aucune offre pour cette entreprise.'),
          for (final offer in offersOfCompany)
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