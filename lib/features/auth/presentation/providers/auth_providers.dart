import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/supabase/supabase_client_provider.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';

/// Auth repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  if (supabaseClient == null) {
    throw StateError('Supabase is not configured');
  }
  return AuthRepositoryImpl(supabaseClient);
});

/// Current authenticated user provider
final currentUserProvider = StreamProvider<AuthUser?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges;
});

/// Is user authenticated provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user.whenData((value) => value != null).value == true;
});

/// Sign up use case provider
final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return SignUpUseCase(authRepository);
});

/// Sign in use case provider
final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return SignInUseCase(authRepository);
});

/// Sign out use case provider
final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return SignOutUseCase(authRepository);
});

/// Sign in notifier for managing sign in state
class SignInNotifier extends StateNotifier<AsyncValue<AuthUser?>> {
  final SignInUseCase _signInUseCase;

  SignInNotifier(this._signInUseCase) : super(const AsyncValue.data(null));

  Future<void> signIn({required String email, required String password}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => _signInUseCase(email: email, password: password),
    );
  }

  void reset() {
    state = const AsyncValue.data(null);
  }
}

/// Sign in state provider
final signInProvider =
    StateNotifierProvider<SignInNotifier, AsyncValue<AuthUser?>>((ref) {
  final signInUseCase = ref.watch(signInUseCaseProvider);
  return SignInNotifier(signInUseCase);
});

/// Sign up notifier for managing sign up state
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

  void reset() {
    state = const AsyncValue.data(null);
  }
}

/// Sign up state provider
final signUpProvider =
    StateNotifierProvider<SignUpNotifier, AsyncValue<AuthUser?>>((ref) {
  final signUpUseCase = ref.watch(signUpUseCaseProvider);
  return SignUpNotifier(signUpUseCase);
});
