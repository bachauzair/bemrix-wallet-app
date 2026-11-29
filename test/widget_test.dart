import 'package:flutter_test/flutter_test.dart';
import 'package:fintech_wallet/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FintechWalletApp());
    expect(find.text('Good Morning 👋'), findsOneWidget);
  });
}
