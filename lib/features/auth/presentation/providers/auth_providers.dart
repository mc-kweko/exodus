import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/supabase/supabase_client_provider.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  if (supabaseClient == null) {
    throw StateError('Supabase is not configured');
  }
  return AuthRepositoryImpl(supabaseClient);
});

final currentUserProvider = StreamProvider<AuthUser?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user.whenData((value) => value != null).value == true;
});

final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) {
  return SignUpUseCase(ref.watch(authRepositoryProvider));
});

final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  return SignInUseCase(ref.watch(authRepositoryProvider));
});

final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return SignOutUseCase(ref.watch(authRepositoryProvider));
});

// ── Sign In ────────────────────────────────────────────────────────────────

class SignInNotifier extends StateNotifier<AsyncValue<AuthUser?>> {
  final SignInUseCase _signInUseCase;
  SignInNotifier(this._signInUseCase) : super(const AsyncValue.data(null));

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => _signInUseCase(email: email, password: password),
    );
  }

  void reset() => state = const AsyncValue.data(null);
}

final signInProvider =
    StateNotifierProvider<SignInNotifier, AsyncValue<AuthUser?>>((ref) {
  return SignInNotifier(ref.watch(signInUseCaseProvider));
});

// ── Member Sign Up ─────────────────────────────────────────────────────────

class SignUpNotifier extends StateNotifier<AsyncValue<AuthUser?>> {
  final SignUpUseCase _signUpUseCase;
  SignUpNotifier(this._signUpUseCase) : super(const AsyncValue.data(null));

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => _signUpUseCase(
        email: email,
        password: password,
        displayName: displayName,
        phoneNumber: phoneNumber,
      ),
    );
  }

  void reset() => state = const AsyncValue.data(null);
}

final signUpProvider =
    StateNotifierProvider<SignUpNotifier, AsyncValue<AuthUser?>>((ref) {
  return SignUpNotifier(ref.watch(signUpUseCaseProvider));
});

// ── Official Sign Up ───────────────────────────────────────────────────────

class OfficialSignUpNotifier extends StateNotifier<AsyncValue<AuthUser?>> {
  final AuthRepository _repository;
  OfficialSignUpNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
    required String phoneNumber,
    required String organization,
    required String title,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => _repository.signUpOfficial(
        email: email,
        password: password,
        displayName: displayName,
        phoneNumber: phoneNumber,
        organization: organization,
        title: title,
      ),
    );
  }

  void reset() => state = const AsyncValue.data(null);
}

final officialSignUpProvider =
    StateNotifierProvider<OfficialSignUpNotifier, AsyncValue<AuthUser?>>((ref) {
  return OfficialSignUpNotifier(ref.watch(authRepositoryProvider));
});
