import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hello_app/main.dart' as app;
import 'package:flutter/material.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Acceptance Tests - Hello App', () {

    testWidgets(
      'DADO que a app inicia, QUANDO nenhum nome foi inserido, ENTÃO o texto de saudação está vazio',
      (WidgetTester tester) async {
        app.main();
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        expect(find.byKey(const Key('displayText')), findsOneWidget);
        expect(find.text(''), findsWidgets);
      },
    );

    testWidgets(
      'DADO que o utilizador escreve um nome, QUANDO carrega em Say Hello, ENTÃO aparece "Hi! my name is João"',
      (WidgetTester tester) async {
        app.main();
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        await tester.enterText(find.byKey(const Key('nameField')), 'João');
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        await tester.tap(find.byKey(const Key('helloButton')));
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        expect(
          find.text('Hi! my name is João'),
          findsOneWidget,
          reason: 'A saudação deve incluir o nome inserido',
        );
      },
    );

    testWidgets(
      'DADO que o utilizador não escreve nada, QUANDO carrega em Say Hello, ENTÃO aparece "Hi! my name is "',
      (WidgetTester tester) async {
        app.main();
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        await tester.tap(find.byKey(const Key('helloButton')));
        await tester.pumpAndSettle();
        await Future.delayed(const Duration(seconds: 2));

        expect(
          find.text('Hi! my name is '),
          findsOneWidget,
        );
      },
    );

  });
}