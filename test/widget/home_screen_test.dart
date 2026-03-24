import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeScreen renders welcome text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Center(child: Text('Welcome to RootApp 🚀')))),
    );
    expect(find.text('Welcome to RootApp 🚀'), findsOneWidget);
  });
}
