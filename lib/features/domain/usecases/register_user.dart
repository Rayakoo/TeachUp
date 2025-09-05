import 'package:hackjam_raion/core/usecases.dart';
import 'package:hackjam_raion/features/domain/entities/user.dart';
import 'package:hackjam_raion/features/domain/repositories/auth_repositories.dart';

class RegisterUser implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUser(this.repository);

  @override
  Future<UserEntity> call(RegisterParams params) async {
    return await repository.register(
      params.email,
      params.password,
      params.name,
      '', // NIK tidak digunakan, bisa dikosongkan
    );
  }
}

class RegisterParams {
  final String email;
  final String password;
  final String name;

  RegisterParams({
    required this.email,
    required this.password,
    required this.name,
  });
}
