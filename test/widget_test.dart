import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:awais_portfolio/main.dart';

void main() {
  testWidgets('portfolio lays out at mobile, breakpoint, and desktop widths', (
    tester,
  ) async {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
    addTearDown(() {
      VisibilityDetectorController.instance.updateInterval = const Duration(
        milliseconds: 500,
      );
    });
    tester.view.devicePixelRatio = 1;

    for (final width in [320.0, 390.0, 820.0, 1024.0, 1440.0]) {
      tester.view.physicalSize = Size(width, 900);
      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(milliseconds: 900));

      expect(find.text('Awais Ali Shah'), findsWidgets);
      expect(find.text('Resume - Coming Soon'), findsOneWidget);
      expect(
        find.text('Building systems\nthat scale, and\nexperiences that feel.'),
        findsOneWidget,
      );
      expect(find.text('Skills & technologies'), findsOneWidget);
      expect(find.text('Projects with purpose.'), findsOneWidget);
      expect(
        find.text('Bachelor of Science in Computer Science'),
        findsOneWidget,
      );
      expect(find.text('awaisalishah616@gmail.com'), findsOneWidget);
      expect(find.text('+92 316 6376300'), findsOneWidget);
      expect(find.text('AI Based Road Work Coordination System'), findsWidgets);
      expect(find.text('FINAL YEAR PROJECT · FYP'), findsOneWidget);
      expect(find.text('Smart Attendance System'), findsWidgets);
      expect(find.text('Expense Tracker Pro'), findsWidgets);
      expect(find.text('QuranClass Pro'), findsWidgets);
      expect(find.text('Live Demo: Coming Soon'), findsNWidgets(4));
      expect(find.widgetWithText(TextButton, 'GitHub'), findsNWidgets(4));
      expect(tester.takeException(), isNull, reason: 'Viewport width: $width');
    }

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
