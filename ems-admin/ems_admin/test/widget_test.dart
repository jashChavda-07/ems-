import 'package:flutter_test/flutter_test.dart';
import 'package:ems_admin/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EmsAdminApp());

    // Verify that our app starts at the login screen.
    // The login screen has "Sign in" button.
    expect(find.text('Sign in'), findsOneWidget);
  });
}
