import '../repositories/church_repository.dart';

class SetActiveChurchUseCase {
  const SetActiveChurchUseCase(this._churchRepository);

  final ChurchRepository _churchRepository;

  Future<void> call(String churchId) {
    return _churchRepository.setActiveChurch(churchId);
  }
}
