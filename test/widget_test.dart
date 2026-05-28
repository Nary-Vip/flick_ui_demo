import 'package:flutter_test/flutter_test.dart';
import 'package:naresh_payment/main.dart';
import 'package:naresh_payment/views/payments/payments.dart';

void main() {
  testWidgets('MyApp renders successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(AddMoneyPage), findsOneWidget);
  });
}
