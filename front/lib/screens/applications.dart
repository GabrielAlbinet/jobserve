import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/offer.dart';
import '../style_constants.dart';
import '../widgets/application_card.dart';
import 'application_form.dart';
import 'offer_detail.dart';

class ApplicationsPage extends StatefulWidget {
  const ApplicationsPage({super.key});

  @override
  State<ApplicationsPage> createState() => _ApplicationsPageState();
}

class _ApplicationsPageState extends State<ApplicationsPage> {
  Future<void> openForm() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const ApplicationFormPage()),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> openDetail(Offer offer) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => OfferDetailPage(offer: offer)),
    );
    if (!mounted) return;
    setState(() {});
  }

  void changeStatus(Offer offer, String status) {
    final now = DateTime.now();
    setState(() {
      offer.application!.status = status;
      offer.application!.lastUpdatedAt = now;
      offer.lastUpdatedAt = now;
    });
  }

  List<Widget> buildCards() {
    return [
      for (final offer in offers)
        if (offer.application != null)
          ApplicationCard(
            title: offer.title,
            subtitle: offer.company.name,
            status: offer.application!.status,
            onTap: () => openDetail(offer),
            onStatusChanged: (status) => changeStatus(offer, status),
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: blue),
            onPressed: openForm,
            child: const Text('Ajouter une candidature'),
          ),
          const SizedBox(height: margin),
          Expanded(child: ListView(children: buildCards())),
        ],
      ),
    );
  }
}