import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter/widgets/login_form.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Login form has email, password and button', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold( 
          body: LoginForm(),
        ),
      ),
    );

    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);
  });
}
