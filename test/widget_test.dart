// This is a basic Flutter widget test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter/services.dart';
import 'package:catholicprayerbook/main.dart';

void main() {
  const MethodChannel channel = MethodChannel('in_app_update');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        if (methodCall.method == 'checkForUpdate') {
          // Return data matching AppUpdateInfo structure if possible, 
          // or just return plain map that parse won't crash on.
          // AppUpdateInfo.fromJson expects keys: updateAvailability, immediateUpdateAllowed, flexibleUpdateAllowed, availableVersionCode, installStatus, packageName, client_version_staleness_days, updatePriority
          return {
            'updateAvailability': 0, // UpdateAvailability.unknown
            'immediateUpdateAllowed': false,
            'flexibleUpdateAllowed': false,
            'availableVersionCode': 1,
            'installStatus': 0,
            'packageName': 'com.example.app',
            'clientVersionStalenessDays': 0,
            'updatePriority': 0,
          };
        }
        return null;
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CatholicPrayerBookApp());
    await tester.pump(); 
    
    // Wait for the 2-second timer in HomeScreen to complete
    await tester.pump(const Duration(seconds: 3));

    // Verify header content
    expect(find.text('Catholic Prayer Book'), findsAtLeastNWidgets(1));  // Appbar + Header
    expect(find.text('& 2026 Roman Missal'), findsOneWidget);

    // Verify that we have the main options (Note: text is upper cased in UI)
    expect(find.text("TODAY'S MASS READINGS"), findsOneWidget);


    // Verify prayers
    expect(find.text('Prayer to Saint Michael'), findsOneWidget);
    expect(find.text("The Apostles' Creed"), findsOneWidget);
    expect(find.text("Act of Contrition"), findsOneWidget);
    expect(find.text("The Angelus"), findsOneWidget);
    expect(find.text("Gloria in Excelsis Deo"), findsOneWidget);
    expect(find.text("Grace Before Meals"), findsOneWidget);
    expect(find.text("Prayer to Guardian Angel"), findsOneWidget);
    expect(find.text("The Memorare"), findsOneWidget);
    expect(find.text("Divine Mercy Chaplet"), findsOneWidget);
    
    // Tap on Rosary to check for instructions
    final rosaryFinder = find.text('The Holy Rosary');
    await tester.ensureVisible(rosaryFinder);
    await tester.tap(rosaryFinder);
    await tester.pumpAndSettle();
    
    final instructionsFinder = find.text('How to Pray the Rosary');
    await tester.ensureVisible(instructionsFinder);
    expect(instructionsFinder, findsOneWidget);
    
    final fatimaFinder = find.text('Recite the Fatima Prayer.');
    await tester.ensureVisible(fatimaFinder);
    expect(fatimaFinder, findsOneWidget);
    
    // Go back
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Check for the new icon
    expect(find.byIcon(Icons.shield), findsOneWidget);
  });
}
