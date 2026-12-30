import 'package:flutter_test/flutter_test.dart';
import 'package:treknepal/app.dart';

void main() {
  testWidgets('app starts and opens onboarding', (tester) async {
    await tester.pumpWidget(const TrekNepalApp());
    expect(find.text('TrekNepal'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Track every day'), findsOneWidget);
  });
}
