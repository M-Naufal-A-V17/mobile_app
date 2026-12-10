import 'package:flutter_test/flutter_test.dart';

import 'package:tiket_Id/main.dart';

void main() {
  testWidgets('App renders splash', (WidgetTester tester) async {
    await tester.pumpWidget(const TiketinApp());
    expect(find.text('Tiketin'), findsOneWidget);
  });
}

