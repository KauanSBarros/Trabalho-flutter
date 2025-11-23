import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow_kauan/main.dart'; // CORRIGIDO: nome do seu pacote
import 'package:flutter/material.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester
        .pumpWidget(const MyApp()); // CORRIGIDO: MyApp em vez de TarefasApp

    // Verify that our app builds correctly
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('AuthPage is the initial screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that AuthPage is the initial screen
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Bem Vindo, Kauan!'), findsOneWidget);
    expect(find.text('RA: 5160965'), findsOneWidget);
  });

  testWidgets('Login form validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap the login button without entering any data
    await tester.tap(find.text('Entrar'));
    await tester.pump();

    // Should show validation errors
    expect(find.text('Por favor, digite seu email'), findsOneWidget);
  });

  testWidgets('Email validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Enter invalid email
    await tester.enterText(find.byType(TextFormField).first, 'invalid-email');
    await tester.tap(find.text('Entrar'));
    await tester.pump();

    // Should show email validation error
    expect(find.text('Email inválido'), findsOneWidget);
  });

  testWidgets('Password validation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Enter short password
    await tester.enterText(find.byType(TextFormField).last, '123');
    await tester.tap(find.text('Entrar'));
    await tester.pump();

    // Should show password validation error
    expect(find.text('Senha deve ter pelo menos 6 caracteres'), findsOneWidget);
  });
}
