import 'package:flutter_test/flutter_test.dart';

import 'package:adivina_el_numero/app/app.dart';

void main() {
  testWidgets('La app muestra el header del juego', (tester) async {
    await tester.pumpWidget(const GuessTheNumberApp());

    expect(find.text('Adivina el número'), findsOneWidget);
  });
}
