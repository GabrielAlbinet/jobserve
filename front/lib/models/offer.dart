import 'application.dart';
import 'company.dart';

class Offer {
  final int id;
  final String title;
  final Company company;
  final int rating;
  final int probability;
  final bool isSpeculative;
  final bool hasConnection;
  final bool hasCorrectDiplomaLevel;
  final bool gotJobInterview;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;
  final Application? application;

  Offer({
    required this.id,
    required this.title,
    required this.company,
    required this.rating,
    required this.probability,
    required this.isSpeculative,
    required this.hasConnection,
    required this.hasCorrectDiplomaLevel,
    required this.gotJobInterview,
    required this.createdAt,
    required this.lastUpdatedAt,
    this.application,
  });
}