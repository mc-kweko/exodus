import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

/// Use case for signing up a new user
class SignUpUseCase {
  final AuthRepository _repository;

  SignUpUseCase(this._repository);

  Future<AuthUser> call({
    required String email,
    required String password,
    required String displayName,
    String? phoneNumber,
  }) {
    return _repository.signUp(
      email: email,
      password: password,
      displayName: displayName,
      phoneNumber: phoneNumber,
    );
  }
}
