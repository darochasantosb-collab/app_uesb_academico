import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:app_uesb_academico/main.dart';

void main() {
  testWidgets('Deve exibir a mensagem do aplicativo',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      find.text('Firebase conectado com sucesso!'),
      findsOneWidget,
    );
  });
}