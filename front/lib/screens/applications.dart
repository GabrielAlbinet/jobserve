import 'package:material_ui/material_ui.dart' hide Card;
import '../fake_data/example_data.dart';
import '../style_constants.dart';
import '../widgets/card.dart';
import 'offer_detail.dart';

List<Card> buildApplicationCards(BuildContext context) {
  final cards = <Card>[];
  for (final offer in offers) {
    if (offer.application != null) {
      cards.add(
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
      );
    }
  }
  return cards;
}

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: blue),
            onPressed: () {},
            child: const Text('Ajouter une candidature'),
          ),
          const SizedBox(height: margin),
          Expanded(child: ListView(children: buildApplicationCards(context))),
        ],
      ),
    );
  }
}