import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_app.dart';

Future<void> _attempt(
  WidgetTester tester,
  String email,
  String password,
) async {
  await tester.enterText(find.byKey(const Key('signin.email')), email);
  await tester.enterText(
    find.descendant(
      of: find.byKey(const Key('signin.password')),
      matching: find.byType(EditableText),
    ),
    password,
  );
  await tester.tap(find.byKey(const Key('signin.submit')));
  await pumpFor(tester, const Duration(milliseconds: 300));
}

void main() {
  testWidgets('valid credentials open the dashboard', (tester) async {
    final h = TestHarness();
    await startSignedIn(tester, h, kEngineer);
    expect(find.text('Fleet overview'), findsOneWidget);
    expect(find.text('Dashboard'), findsWidgets);
  });

  testWidgets('client-side validation runs before calling the server', (
    tester,
  ) async {
    await usePhoneSurface(tester);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    await _attempt(tester, 'not-an-email', '');
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);
  });

  testWidgets('invalid credentials show remaining attempts', (tester) async {
    await usePhoneSurface(tester);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    await _attempt(tester, kViewer, 'wrong-password');
    expect(
      find.text('Invalid email or password. 4 attempts left before lock.'),
      findsOneWidget,
    );
    await _attempt(tester, kViewer, 'wrong-again');
    expect(
      find.text('Invalid email or password. 3 attempts left before lock.'),
      findsOneWidget,
    );
  });

  testWidgets('five failures lock the account with a countdown', (
    tester,
  ) async {
    await usePhoneSurface(tester);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    for (var i = 0; i < 5; i++) {
      await _attempt(tester, kViewer, 'wrong-$i');
    }
    expect(
      find.textContaining('Account locked, try again in 1'),
      findsOneWidget,
    );
    final button = tester.widget<FilledButton>(
      find.byKey(const Key('signin.submit')),
    );
    expect(
      button.onPressed,
      isNull,
      reason: 'Sign in is disabled while locked',
    );
    await pumpFor(tester, const Duration(seconds: 2));
    expect(
      find.textContaining(RegExp(r'Account locked, try again in 14:5\d')),
      findsOneWidget,
    );
  });

  testWidgets('disabled account message only after a correct password', (
    tester,
  ) async {
    await usePhoneSurface(tester);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    await _attempt(tester, 'bilal@acoustic.demo', 'wrong');
    expect(find.textContaining('Invalid email or password'), findsOneWidget);
    await _attempt(tester, 'bilal@acoustic.demo', kPassword);
    expect(find.textContaining('has been disabled'), findsOneWidget);
  });

  testWidgets('verified but unapproved users see Waiting for approval', (
    tester,
  ) async {
    await usePhoneSurface(tester);
    await tester.pumpWidget(TestHarness().app());
    await pumpUntil(tester, find.byKey(const Key('signin.email')));
    await _attempt(tester, 'hira@acoustic.demo', kPassword);
    await pumpUntil(tester, find.text('Waiting for approval'));
    expect(find.text('Sign out'), findsOneWidget);
  });
}
