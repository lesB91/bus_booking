import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bus_booking/main.dart';

void main() {
  testWidgets('booking flow opens trip results, seat selection, and checkout', (
    tester,
  ) async {
    await tester.pumpWidget(const TransitGoApp());

    expect(find.text('Good morning, Alex 👋'), findsOneWidget);

    await tester.tap(find.text('Routes'));
    await tester.pumpAndSettle();
    expect(find.text('Trip Results'), findsOneWidget);

    await tester.tap(find.text('Select Seat').first);
    await tester.pumpAndSettle();
    expect(find.text('Seat Selection'), findsOneWidget);

    await tester.tap(find.text('Continue to Details'));
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.ensureVisible(fields.at(0));
    await tester.enterText(fields.at(0), 'Brian Omondi');
    await tester.ensureVisible(fields.at(2));
    await tester.enterText(fields.at(2), '+254 712 345 678');
    await tester.ensureVisible(fields.at(3));
    await tester.enterText(fields.at(3), 'brian@example.com');

    await tester.scrollUntilVisible(
      find.text('Fare Breakdown'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Fare Breakdown'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('M-Pesa / Safaricom (Express STK Push)'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('M-Pesa / Safaricom (Express STK Push)'), findsOneWidget);

    await tester.tap(find.textContaining('Confirm & Pay'));
    await tester.pumpAndSettle();
    expect(find.text('My Trips'), findsWidgets);
    expect(find.text('Brian Omondi'), findsOneWidget);
    expect(find.text('Nairobi → Kisumu'), findsOneWidget);
  });
}
