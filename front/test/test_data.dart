import 'package:jobserve/models/application.dart';
import 'package:jobserve/models/company.dart';
import 'package:jobserve/models/offer.dart';

final testCompany = Company(id: 1, name: 'Test SA', createdAt: DateTime(2026, 1, 1));

Offer makeOffer({
  int rating = 5,
  bool hasConnection = false,
  bool hasApplication = false,
  bool hasCorrectDiplomaLevel = false,
  bool gotJobInterview = false,
  Company? company,
}) {
  final date = DateTime(2026, 1, 1);

  return Offer(
    id: 1,
    title: 'Offre de test',
    company: company ?? testCompany,
    rating: rating,
    probability: 1,
    isSpeculative: false,
    hasConnection: hasConnection,
    hasCorrectDiplomaLevel: hasCorrectDiplomaLevel,
    gotJobInterview: gotJobInterview,
    createdAt: date,
    lastUpdatedAt: date,
    application: hasApplication
        ? Application(
            id: 1,
            status: 'Postulé',
            appliedForAt: date,
            createdAt: date,
            lastUpdatedAt: date,
          )
        : null,
  );
}