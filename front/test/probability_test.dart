import 'package:flutter_test/flutter_test.dart';
import 'package:jobserve/probability.dart';

import 'test_data.dart';

void main() {
  test('aucun critère rempli : niveau 1, Peu probable', () {
    final offer = makeOffer();

    expect(criteriaMet(offer), 0);
    expect(probabilityLevel(offer), 1);
    expect(probabilityLabel(offer), 'Peu probable');
  });

  test('deux critères remplis : niveau 3, Très probable', () {
    final offer = makeOffer(hasConnection: true, gotJobInterview: true);

    expect(criteriaMet(offer), 2);
    expect(probabilityLevel(offer), 3);
    expect(probabilityLabel(offer), 'Très probable');
  });

  test('quatre critères remplis : niveau 5, Fait', () {
    final offer = makeOffer(
      hasConnection: true,
      hasApplication: true,
      hasCorrectDiplomaLevel: true,
      gotJobInterview: true,
    );

    expect(criteriaMet(offer), 4);
    expect(probabilityLevel(offer), 5);
    expect(probabilityLabel(offer), 'Fait');
  });

  test('chaque critère compte pour un', () {
    expect(criteriaMet(makeOffer(hasConnection: true)), 1);
    expect(criteriaMet(makeOffer(hasApplication: true)), 1);
    expect(criteriaMet(makeOffer(hasCorrectDiplomaLevel: true)), 1);
    expect(criteriaMet(makeOffer(gotJobInterview: true)), 1);
  });
}