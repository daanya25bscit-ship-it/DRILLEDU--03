import 'package:flutter_test/flutter_test.dart';

import 'package:drilledu/main.dart';

void main() {
  testWidgets('DrillEduApp builds', (WidgetTester tester) async {
    await tester.pumpWidget(const DrillEduApp());
    expect(find.byType(DrillEduApp), findsOneWidget);
  });
}
