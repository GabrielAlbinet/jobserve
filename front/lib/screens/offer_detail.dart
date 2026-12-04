import 'package:material_ui/material_ui.dart';
import '../models/application.dart';
import '../models/offer.dart';
import '../style_constants.dart';
import '../widgets/info.dart';

const probabilityLabels = [
  'Peu probable',
  'Probable',
  'Très probable',
  'Extrêmement probable',
  'Fait',
];

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String yesNo(bool value) {
  return value ? 'Oui' : 'Non';
}

class OfferDetailPage extends StatelessWidget {
  final Offer offer;

  const OfferDetailPage({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    final application = offer.application;

    var sentOn = '—';
    if (application != null) {
      sentOn = formatDate(application.appliedForAt);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(offer.title)),
      body: ListView(
        padding: const EdgeInsets.all(margin),
        children: [
          Info(label: 'Entreprise', value: offer.company.name),
          Info(
            label: 'Ville',
            value: offer.company.city ?? 'Ville non renseignée',
          ),
          Info(label: 'Note', value: '${offer.rating} / 10'),
          Info(
            label: 'Probabilité',
            value: probabilityLabels[offer.probability - 1],
          ),
          Info(label: 'Offre spontanée', value: yesNo(offer.isSpeculative)),
          Info(
            label: 'Contact dans l\'entreprise',
            value: yesNo(offer.hasConnection),
          ),
          Info(
            label: 'Niveau de diplôme adapté',
            value: yesNo(offer.hasCorrectDiplomaLevel),
          ),
          Info(label: 'Entretien obtenu', value: yesNo(offer.gotJobInterview)),
          Info(
            label: 'Candidature',
            value: application?.status ?? noApplication,
          ),
          Info(label: 'Candidature envoyée le', value: sentOn),
          Info(label: 'Offre créée le', value: formatDate(offer.createdAt)),
          Info(
            label: 'Dernière mise à jour',
            value: formatDate(offer.lastUpdatedAt),
          ),
        ],
      ),
    );
  }
}