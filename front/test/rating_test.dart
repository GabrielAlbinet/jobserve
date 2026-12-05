import 'package:flutter_test/flutter_test.dart';
import 'package:jobserve/fake_data/example_data.dart';
import 'package:jobserve/models/offer.dart';
import 'package:jobserve/rating.dart';

import 'test_data.dart';

void main() {
  group('offerBonus', () {
    test('vaut 0 sans contact ni candidature', () {
      expect(offerBonus(makeOffer()), 0);
    });

    test('vaut 1 avec un contact seulement', () {
      expect(offerBonus(makeOffer(hasConnection: true)), 1);
    });

    test('vaut 1 avec une candidature seulement', () {
      expect(offerBonus(makeOffer(hasApplication: true)), 1);
    });

    test('vaut 2 avec un contact et une candidature', () {
      expect(offerBonus(makeOffer(hasConnection: true, hasApplication: true)), 2);
    });
  });

  group('offerScore', () {
    test('est la note saisie sans bonus', () {
      expect(offerScore(makeOffer(rating: 8)), 8);
    });

    test('ajoute les deux bonus', () {
      expect(
        offerScore(makeOffer(rating: 7, hasConnection: true, hasApplication: true)),
        9,
      );
    });

    test('est bloquée à 10', () {
      expect(offerScore(makeOffer(rating: 10, hasConnection: true)), 10);
    });
  });

  group('companyScore', () {
    late List<Offer> savedOffers;

    setUp(() {
      savedOffers = List.of(offers);
      offers.clear();
    });

    tearDown(() {
      offers.clear();
      offers.addAll(savedOffers);
    });

    test('est nul sans offre', () {
      expect(companyScore(testCompany), isNull);
    });

    test('est la meilleure note finale des offres auxquelles il est lié', () {
      offers.add(makeOffer(rating: 6));
      offers.add(makeOffer(rating: 8, hasConnection: true));

      expect(companyScore(testCompany), 9);
    });
  });
}