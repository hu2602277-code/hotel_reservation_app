
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/Dashboard_page.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  testWidgets(
    'Stay on the same page when both dates are empty',
    (tester) async {
      await mockNetworkImagesFor(() async {
      // Both check-in and check-out dates are empty.
      await tester.pumpWidget(
        MaterialApp(
          home: DashboardPage(),
        ),
      );

      await tester.pumpAndSettle();

      // Click the Next button.
      await tester.ensureVisible(find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      // Stay on the same page and do not go to the room selection page.
      expect(find.byType(DashboardPage), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      });
    },
  );
}

