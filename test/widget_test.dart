// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:student_dashboard/main.dart';
import 'package:student_dashboard/widgets/quick_action_card.dart';

void main() {
  testWidgets('Dashboard screen loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StudentDashboardApp());

    // Verify the dashboard screen is displayed.
    expect(find.text('Saron'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
  });

  testWidgets('Dashboard renders at phone size without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudentDashboardApp());

    expect(tester.takeException(), isNull);
  });

  testWidgets('Tapping a quick action selects only that card', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudentDashboardApp());

    List<QuickActionCard> cards() =>
        tester.widgetList<QuickActionCard>(find.byType(QuickActionCard)).toList();

    // Initially no card is selected.
    expect(cards().every((card) => !card.isSelected), isTrue);

    // Tap Library: it becomes the only selected card.
    await tester.tap(find.text('Library'));
    await tester.pump();
    expect(cards().where((card) => card.isSelected).length, 1);
    expect(
      cards().firstWhere((card) => card.isSelected).label,
      'Library',
    );

    // Tap Grades: the active state moves to the newly selected card.
    await tester.tap(find.text('Grades'));
    await tester.pump();
    expect(cards().where((card) => card.isSelected).length, 1);
    expect(
      cards().firstWhere((card) => card.isSelected).label,
      'Grades',
    );
  });
}
