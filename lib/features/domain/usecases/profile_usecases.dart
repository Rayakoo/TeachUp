import 'package:hackjam_raion/features/data/models/profile_model.dart';

import '../repositories/profile_repository.dart';

class CreateProfile {
  final ProfileRepository repository;
  CreateProfile(this.repository);

  Future<void> call(Map<String, dynamic> profileData) async {
    await repository.createProfile(profileData as ProfileModel);
  }
}

class GetProfile {
  final ProfileRepository repository;
  GetProfile(this.repository);

  Future<ProfileModel?> call(String userId) async {
    return await repository.getProfile(userId);
  }
}

class UpdateProfile {
  final ProfileRepository repository;
  UpdateProfile(this.repository);

  Future<void> call(String userId, Map<String, dynamic> profileData) async {
    await repository.updateProfile(userId, profileData);
  }
}
