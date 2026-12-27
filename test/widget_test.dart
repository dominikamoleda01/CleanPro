import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cleanpro/main.dart';
import 'package:cleanpro/widgets/czysta_pasja_mark.dart';

void main() {
  testWidgets('Ekran główny i szczegóły prania dywanów', (tester) async {
    await tester.pumpWidget(const CleanProApp());

    expect(find.byType(CzystaPasjaMark), findsOneWidget);
    expect(find.byIcon(Icons.auto_awesome), findsNothing);
    expect(find.text('CleanPro'), findsOneWidget);
    expect(find.text('by Czysta Pasja'), findsOneWidget);
    expect(find.text('Czystość która robi wrażenie.'), findsOneWidget);
    expect(
      find.text(
        'Usuwamy plamy, zabrudzenia i nieprzyjemne zapachy. Pracujemy na profesjonalnym sprzęcie i bezpiecznych środkach.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Pranie dywanów'));
    await tester.pumpAndSettle();

    expect(find.text('Opis usługi'), findsOneWidget);
    expect(find.text('Zakres usługi'), findsOneWidget);
    expect(find.text('Cena: od 79 zł'), findsOneWidget);
    expect(find.text('Głębokie pranie ekstrakcyjne'), findsOneWidget);
    expect(find.text('Uzyskaj wycenę'), findsOneWidget);
  });

  testWidgets('Formularz wyceny waliduje pola wymagane', (tester) async {
    await tester.pumpWidget(const CleanProApp());

    await tester.scrollUntilVisible(
      find.text('Uzyskaj wycenę'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Uzyskaj wycenę').first);
    await tester.pumpAndSettle();

    expect(find.text('Imię *'), findsOneWidget);
    expect(find.text('Telefon *'), findsOneWidget);
    expect(find.text('Rodzaj usługi *'), findsOneWidget);
    expect(find.text('Dodatkowe informacje'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Wyślij zapytanie'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Wyślij zapytanie'));
    await tester.pumpAndSettle();

    expect(find.text('Podaj imię'), findsOneWidget);
    expect(find.text('Podaj numer telefonu'), findsOneWidget);
    expect(find.text('Wybierz rodzaj usługi'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Anna');
    await tester.enterText(find.byType(TextFormField).at(1), '500 600 700');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pranie dywanów').last);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Wyślij zapytanie'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Wyślij zapytanie'));
    await tester.pumpAndSettle();

    expect(find.text('Podaj imię'), findsNothing);
    expect(find.text('Wybierz rodzaj usługi'), findsNothing);
    expect(
      find.text('Formularz został sprawdzony. Dane nie są jeszcze wysyłane do serwera.'),
      findsOneWidget,
    );
  });
}
