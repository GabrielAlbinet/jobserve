import 'application.dart';
import 'company.dart';

class Offer {
  final int id;
  String title;
  Company company;
  final int rating;
  final int probability;
  bool isSpeculative;
  bool hasConnection;
  bool hasCorrectDiplomaLevel;
  bool gotJobInterview;
  final DateTime createdAt;
  DateTime lastUpdatedAt;
  Application? application;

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