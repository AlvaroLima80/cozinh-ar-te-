import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cozinharte/main.dart';

void main() {
  testWidgets('Tela inicial carrega com os elementos básicos',
      (WidgetTester tester) async {
    // Constrói o app
    await tester.pumpWidget(const CozinharteApp());

    // Verifica se o texto do título aparece
    expect(find.text('COZINH[AR-TE]'), findsOneWidget);

    // Verifica se os campos "Nome" e "Senha" aparecem
    expect(find.widgetWithText(TextField, 'Nome'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Senha'), findsOneWidget);

    // Verifica se o botão "Entrar" aparece
    expect(find.widgetWithText(ElevatedButton, 'Entrar'), findsOneWidget);

    // Verifica se os links aparecem
    expect(find.text('Cadastrar usuário'), findsOneWidget);
    expect(find.text('Esqueci a senha'), findsOneWidget);
  });
}
