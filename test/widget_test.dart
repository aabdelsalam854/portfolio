import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('PortfolioApp renders the portfolio landing page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PortfolioApp());

    expect(find.byType(PortfolioPage), findsOneWidget);
    expect(
      find.text('AVAILABLE FOR Q3/Q4 MOBILE ARCHITECTURE PROJECTS & STAFF ROLES'),
      findsOneWidget,
    );
  });
}
