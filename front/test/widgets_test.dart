import 'package:flutter_test/flutter_test.dart';
import 'package:jobserve/fake_data/example_data.dart';
import 'package:jobserve/models/company.dart';
import 'package:jobserve/screens/dashboard.dart';
import 'package:jobserve/screens/offer_form.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpPage(WidgetTester tester, Widget home) async {
  await tester.binding.setSurfaceSize(const Size(1600, 1000));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(MaterialApp(home: home));
}

void main() {
  testWidgets('le dashboard affiche les colonnes, les cartes et les boutons', (tester) async {
    await pumpPage(
      tester,
      Scaffold(body: DashboardPage(onSeeApplications: () {})),
    );

    expect(find.text('Offres'), findsOneWidget);
    expect(find.text('Entreprises'), findsOneWidget);
    expect(find.text('Développeur Spring Boot'), findsOneWidget);
    expect(find.text('Développeur Flutter'), findsOneWidget);
    expect(find.text('CGI'), findsOneWidget);
    expect(find.text('Ajouter une entreprise'), findsOneWidget);
    expect(find.text('Ajouter une offre'), findsOneWidget);
    expect(find.text('Voir les candidatures'), findsOneWidget);
  });

  testWidgets("le bouton Enregistrer du formulaire d'offre attend un titre et une entreprise", (tester) async {
    await pumpPage(tester, const OfferFormPage());
    final saveButton = find.widgetWithText(FilledButton, 'Enregistrer');

    expect(tester.widget<FilledButton>(saveButton).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Développeur Dart');
    await tester.pump();
    expect(tester.widget<FilledButton>(saveButton).onPressed, isNull);

    await tester.tap(find.byType(DropdownButtonFormField<Company>));
    await tester.pumpAndSettle();
    await tester.tap(find.text(companies.first.name).last);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(saveButton).onPressed, isNotNull);
  });
}