import '../repositories/auth_repository.dart';

/// Use case for signing out a user
class SignOutUseCase {
  final AuthRepository _repository;

  SignOutUseCase(this._repository);

  Future<void> call() {
    return _repository.signOut();
  }
}
