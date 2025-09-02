// This is a basic Flutter widget test for the App Cloner app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:app_cloner/main.dart';
import 'package:app_cloner/providers/app_provider.dart';

void main() {
  testWidgets('App Cloner app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppProvider(),
        child: const AppClonerApp(),
      ),
    );

    // Verify that the app title is displayed.
    expect(find.text('App Cloner'), findsOneWidget);

    // Verify that the bottom navigation bar is present.
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    // Verify that the main tabs are present.
    expect(find.text('Cloned Apps'), findsOneWidget);
    expect(find.text('All Apps'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    // Tap on the "All Apps" tab.
    await tester.tap(find.text('All Apps'));
    await tester.pump();

    // Wait for the app to load and then check for search functionality
    await tester.pumpAndSettle();
    
    // Verify that we're on the All Apps tab (should show search bar).
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Search apps...'), findsOneWidget);
  });

  testWidgets('Settings tab navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppProvider(),
        child: const AppClonerApp(),
      ),
    );

    // Tap on the "Settings" tab.
    await tester.tap(find.text('Settings'));
    await tester.pump();
    
    // Wait for the settings screen to load
    await tester.pumpAndSettle();

    // Verify that we're on the Settings tab.
    expect(find.text('App Information'), findsOneWidget);
    expect(find.text('Permissions'), findsOneWidget);
    expect(find.text('Storage & Data'), findsOneWidget);
    expect(find.text('Actions'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('Cloned Apps tab shows empty state', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppProvider(),
        child: const AppClonerApp(),
      ),
    );

    // Wait for the app to initialize
    await tester.pumpAndSettle();

    // Verify that the Cloned Apps tab shows the empty state
    expect(find.text('No cloned apps yet'), findsOneWidget);
    expect(find.text('Go to All Apps to clone your first app'), findsOneWidget);
  });
}
