import 'package:ecomerceapp/features/auth/domain/repositories/auth_repository.dart';

class UpdateProfileUsecase {
  final AuthRepository repository;

  UpdateProfileUsecase(this.repository);

  Future<void> call({
    required String fullName,
    required String email,
  }) {
    return repository.updateProfile(
      fullName: fullName,
      email: email,
    );
  }
}