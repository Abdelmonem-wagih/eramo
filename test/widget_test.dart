// Basic smoke test for the Amtalak home screen.

import 'package:flutter_test/flutter_test.dart';

import 'package:eramo/main.dart';

void main() {
  testWidgets('Home screen renders the search bar and bottom navigation', (tester) async {
    await tester.pumpWidget(const AmtalakApp());

    // Skip past the splash screen's fixed delay before it navigates on.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('كيف يمكننا مساعدتك'), findsOneWidget);
    expect(find.text('عقاراتي'), findsOneWidget);
  });
}
