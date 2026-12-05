import 'models/offer.dart';

const probabilityLabels = [
  'Peu probable',
  'Probable',
  'Très probable',
  'Extrêmement probable',
  'Fait',
];

int criteriaMet(Offer offer) {
  final criteria = [
    offer.hasConnection,
    offer.application != null,
    offer.hasCorrectDiplomaLevel,
    offer.gotJobInterview,
  ];
  return criteria.where((met) => met).length;
}

int probabilityLevel(Offer offer) {
  return criteriaMet(offer) + 1;
}

String probabilityLabel(Offer offer) {
  return probabilityLabels[probabilityLevel(offer) - 1];
}