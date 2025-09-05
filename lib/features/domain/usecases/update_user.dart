import 'package:hackjam_raion/features/domain/repositories/profile_repository.dart';

class UpdateUser {
  final ProfileRepository repository;

  UpdateUser(this.repository);

  Future<void> call(String userId, Map<String, dynamic> userData) async {
    await repository.updateProfile(userId, userData);
  }
}
