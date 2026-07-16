import 'package:flutter_test/flutter_test.dart';

import 'package:river_pod_project/main.dart';

void main() {
  testWidgets('Products catalog smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title is "Sale Products".
    
    expect(find.text('Sale Products'), findsOneWidget);

    // Verify that "Product 1" (from our provider list) is displayed.
    expect(find.text('Product 1'), findsOneWidget);
  });
}