import 'dart:math';

import 'fake_data/example_data.dart';
import 'models/company.dart';
import 'models/offer.dart';

const maxRating = 10;

int offerBonus(Offer offer) {
  final connection = offer.hasConnection ? 1 : 0;
  final application = offer.application != null ? 1 : 0;
  return connection + application;
}

int offerScore(Offer offer) {
  return min(offer.rating + offerBonus(offer), maxRating);
}

int? companyScore(Company company) {
  final scores = offers
      .where((offer) => offer.company.id == company.id)
      .map(offerScore)
      .toList();

  if (scores.isEmpty) return null;
  return scores.reduce(max);
}