import 'package:expense_tracker/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows sign-in screen and navigates to sign-up', (tester) async {
    await tester.pumpWidget(const ExpenseTrackerApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign Up').last);
    await tester.tap(find.text('Sign Up').last, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });
}
