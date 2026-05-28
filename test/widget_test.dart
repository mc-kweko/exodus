// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exodus_app/app/app.dart';
import 'package:exodus_app/features/auth/domain/entities/auth_user.dart';
import 'package:exodus_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:exodus_app/features/auth/presentation/providers/auth_providers.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<void> deleteAccount() async {}

  @override
  Future<AuthUser?> getCurrentUser() async => null;

  @override
  Stream<AuthUser?> get authStateChanges => Stream<AuthUser?>.value(null);

  @override
  Future<void> resetPassword({required String email}) async {}

  @override
  Future<AuthUser> signIn({required String email, required String password}) async {
    throw UnimplementedError();
  }

  @override
  Future<void> signInWithOTP({required String phoneNumber}) async {}

  @override
  Future<AuthUser> signUp({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<AuthUser> signUpOfficial({
    required String email,
    required String password,
    required String displayName,
    required String phoneNumber,
    required String organization,
    required String title,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<AuthUser> updateProfile({
    String? displayName,
    String? phoneNumber,
    String? profilePictureUrl,
    String? bio,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<AuthUser> verifyOTP({
    required String phoneNumber,
    required String token,
  }) async {
    throw UnimplementedError();
  }
}

void main() {
  testWidgets('App renders EXODUS title', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(_FakeAuthRepository())],
        child: const ExodusApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('EXODUS'), findsWidgets);
  });
}
