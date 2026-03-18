// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:mesook_mobile/providers/auth_provider.dart';
import 'package:mesook_mobile/providers/counter_provider.dart';
import 'package:mesook_mobile/screens/home_screen.dart';
import 'package:mesook_mobile/services/auth_service.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final mockUser = MockUser(uid: '123', email: 'test@example.com');
    final mockAuth = MockFirebaseAuth(mockUser: mockUser);
    final authProvider = AuthProvider(authService: AuthService(firebaseAuth: mockAuth));
    authProvider.init();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
          ChangeNotifierProvider(create: (_) => CounterProvider()),
        ],
        child: const MaterialApp(home: HomeScreen(title: 'Mesook Home')),
      ),
    );

    // Allow the auth state changes to propagate.
    await tester.pumpAndSettle();

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
