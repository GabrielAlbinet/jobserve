import '../models/application.dart';
import '../models/company.dart';
import '../models/offer.dart';

final companies = [
  Company(id: 1, name: 'Drosalys', city: 'Clermont-Ferrand', createdAt: DateTime(2026, 11, 2)),
  Company(id: 2, name: 'Axis Solutions', city: 'Vichy', createdAt: DateTime(2026, 11, 3)),
  Company(id: 3, name: 'Devoteam', city: 'Toulouse', createdAt: DateTime(2026, 11, 5)),
  Company(id: 4, name: 'Cap Gemini', createdAt: DateTime(2026, 11, 8)),
  Company(id: 5, name: 'Overscan', city: 'Clermont-Ferrand', createdAt: DateTime(2026, 11, 10)),
  Company(id: 6, name: 'CGI', createdAt: DateTime(2026, 11, 12)),
];

final offers = [
  Offer(
    id: 1,
    title: 'Développeur Flutter',
    company: companies[0],
    rating: 8,
    probability: 2,
    isSpeculative: false,
    hasConnection: false,
    hasCorrectDiplomaLevel: true,
    gotJobInterview: false,
    createdAt: DateTime(2026, 11, 20),
    lastUpdatedAt: DateTime(2026, 11, 20),
  ),
  Offer(
    id: 2,
    title: 'Développeur Spring Boot',
    company: companies[1],
    rating: 7,
    probability: 3,
    isSpeculative: false,
    hasConnection: true,
    hasCorrectDiplomaLevel: true,
    gotJobInterview: false,
    createdAt: DateTime(2026, 11, 18),
    lastUpdatedAt: DateTime(2026, 11, 22),
    application: Application(
      id: 1,
      status: 'Postulé',
      appliedForAt: DateTime(2026, 11, 22),
      createdAt: DateTime(2026, 11, 20),
      lastUpdatedAt: DateTime(2026, 11, 22),
    ),
  )
];