const noApplication = 'Pas de candidature';

const applicationStatuses = [
  noApplication,
  'Postulé',
  'Relancé',
  'Entretien',
  'Offre reçue',
  'Accepté',
  'Refusé',
  'Abandonné',
];

class Application {
  final int id;
  String status;
  final DateTime appliedForAt;
  final DateTime createdAt;
  DateTime lastUpdatedAt;

  Application({
    required this.id,
    required this.status,
    required this.appliedForAt,
    required this.createdAt,
    required this.lastUpdatedAt,
  });
}