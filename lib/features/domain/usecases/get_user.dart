import 'package:hackjam_raion/features/domain/repositories/profile_repository.dart';

class GetUserData {
  final ProfileRepository repository;

  GetUserData(this.repository);

  Future<Map<String, dynamic>?> call(String userId) async {
    final profile = await repository.getProfile(userId);
    return profile?.toJson();
  }
}

