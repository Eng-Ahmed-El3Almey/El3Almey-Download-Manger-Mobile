import 'package:flutter_test/flutter_test.dart';
import 'package:el3almey_download_manager_mobile/main.dart';

void main() {
  testWidgets('App displays the branded splash screen and opens the dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(const El3AlmeyApp());

    expect(find.text('El3Almey'), findsOneWidget);
    expect(find.text('DOWNLOAD MANAGER'), findsOneWidget);

    // Advance the fake clock past the splash delay and finish the transition.
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
  });
}
