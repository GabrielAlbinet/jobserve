import 'package:material_ui/material_ui.dart';

import '../fake_data/example_data.dart';
import '../models/application.dart';
import '../models/offer.dart';
import '../probability.dart';
import '../rating.dart';
import '../style_constants.dart';
import '../widgets/confirmation.dart';
import '../widgets/info.dart';
import 'offer_form.dart';

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String yesNo(bool value) {
  return value ? 'Oui' : 'Non';
}

String bonusLabel(Offer offer) {
  final parts = [
    if (offer.hasConnection) 'contact +1',
    if (offer.application != null) 'candidature envoyée +1',
  ];
  return parts.isEmpty ? 'Aucun' : parts.join(', ');
}

class OfferDetailPage extends StatefulWidget {
  final Offer offer;

  const OfferDetailPage({super.key, required this.offer});

  @override
  State<OfferDetailPage> createState() => _OfferDetailPageState();
}

class _OfferDetailPageState extends State<OfferDetailPage> {
  Future<void> edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OfferFormPage(offer: widget.offer),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  Future<void> delete() async {
    final message = widget.offer.application == null
        ? 'Cette action est définitive.'
        : 'Sa candidature sera aussi supprimée. Cette action est définitive.';

    final confirmed = await confirmDeletion(
      context,
      title: 'Supprimer ${widget.offer.title} ?',
      message: message,
    );
    if (!confirmed) return;

    offers.remove(widget.offer);

    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final offer = widget.offer;
    final application = offer.application;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(offer.title)),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          Info(label: 'Entreprise', value: offer.company.name),
          Info(label: 'Ville', value: offer.company.city ?? 'Ville non renseignée'),
          Info(label: 'Note saisie', value: '${offer.rating} / 10'),
          Info(label: 'Bonus', value: bonusLabel(offer)),
          Info(label: 'Note finale', value: '${offerScore(offer)} / 10'),
          Info(
            label: 'Probabilité',
            value: '${probabilityLabel(offer)} (${probabilityLevel(offer)}/5)',
          ),
          Info(label: 'Critères remplis', value: '${criteriaMet(offer)} sur 4'),
          Info(label: 'Offre spontanée', value: yesNo(offer.isSpeculative)),
          Info(label: "Contact dans l'entreprise", value: yesNo(offer.hasConnection)),
          Info(label: 'Niveau de diplôme adapté', value: yesNo(offer.hasCorrectDiplomaLevel)),
          Info(label: 'Entretien obtenu', value: yesNo(offer.gotJobInterview)),
          Info(label: 'Candidature', value: application?.status ?? noApplication),
          Info(
            label: 'Candidature envoyée le',
            value: application == null ? '—' : formatDate(application.appliedForAt),
          ),
          Info(label: 'Offre créée le', value: formatDate(offer.createdAt)),
          Info(label: 'Dernière mise à jour', value: formatDate(offer.lastUpdatedAt)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: blue),
                onPressed: edit,
                child: const Text("Modifier l'offre"),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                ),
                onPressed: delete,
                child: const Text("Supprimer l'offre"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}