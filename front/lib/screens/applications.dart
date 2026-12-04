import 'package:material_ui/material_ui.dart' hide Card;

import '../fake_data/example_data.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import 'application_form.dart';
import 'offer_detail.dart';

List<Card> buildApplicationCards(BuildContext context) {
  return [
    for (final offer in offers)
      if (offer.application != null)
        Card(
          title: offer.title,
          subtitle: offer.company.name,
          badge: offer.application!.status,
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
          Expanded(
            child: ListView(children: buildApplicationCards(context)),
          ),
        ],
      ),
    );
  }
}