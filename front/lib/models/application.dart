class Application {
  final int id;
  final String status;
  final DateTime appliedForAt;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;

  Application({
    required this.id,
    required this.status,
    required this.appliedForAt,
    required this.createdAt,
    required this.lastUpdatedAt,
  });
}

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