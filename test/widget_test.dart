import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_practica10/main.dart';

void main() {
  testWidgets('renders the static HBO Max inspired home page', (tester) async {
    await tester.pumpWidget(const MaxVisualApp());

    expect(find.text('HBO'), findsWidgets);
    expect(find.text('The One to Watch'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();

    expect(find.text('Choose your HBO Max plan'), findsOneWidget);
    expect(find.text('Standard'), findsOneWidget);
  });
}
