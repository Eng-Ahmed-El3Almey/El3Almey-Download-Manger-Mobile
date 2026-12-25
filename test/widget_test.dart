import 'package:flutter_test/flutter_test.dart';
import 'package:el3almey_download_manager_mobile/main.dart';

void main() {
  testWidgets('App displays the branded splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const El3AlmeyApp());
    expect(find.text('El3Almey'), findsOneWidget);
    expect(find.text('Download Manager'), findsOneWidget);
  });
}
