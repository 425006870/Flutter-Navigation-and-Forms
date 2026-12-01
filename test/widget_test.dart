import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week15_navigation_forms/main.dart';

void main() {
  testWidgets('Form screen loads with both fields',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Week15App());
    await tester
        .pump(const Duration(seconds: 2)); // let header animation settle

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('Empty submit shows both required errors',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Week15App());
    await tester.pump(const Duration(seconds: 2));

    await tester.tap(find.text('Continue'));
    await tester.pump();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    // Must NOT have navigated
    expect(find.text('You\'re all set!'), findsNothing);
  });

  testWidgets('Malformed email is rejected', (WidgetTester tester) async {
    await tester.pumpWidget(const Week15App());
    await tester.pump(const Duration(seconds: 2));

    await tester.enterText(find.byType(TextFormField).first, 'Alex Morgan');
    await tester.enterText(find.byType(TextFormField).last, 'not-an-email');
    await tester.tap(find.text('Continue'));
    await tester.pump();

    expect(find.text('Enter a valid email (e.g. alex@domain.com)'),
        findsOneWidget);
    expect(find.text('You\'re all set!'), findsNothing);
  });

  testWidgets('Valid input navigates and displays data',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Week15App());
    await tester.pump(const Duration(seconds: 2));

    await tester.enterText(find.byType(TextFormField).first, 'Alex Morgan');
    await tester.enterText(find.byType(TextFormField).last, 'alex@domain.com');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('You\'re all set!'), findsOneWidget);
    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('alex@domain.com'), findsOneWidget);
    expect(find.text('Back to Form'), findsOneWidget);
  });

  testWidgets('Back button returns to form with data preserved',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Week15App());
    await tester.pump(const Duration(seconds: 2));

    await tester.enterText(find.byType(TextFormField).first, 'Jane Cruz');
    await tester.enterText(
        find.byType(TextFormField).last, 'jane@school.edu.ph');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Back to Form'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Jane Cruz'), findsOneWidget);
    expect(find.text('jane@school.edu.ph'), findsOneWidget);
  });
}
