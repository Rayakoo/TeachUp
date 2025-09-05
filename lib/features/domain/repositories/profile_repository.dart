import 'package:hackjam_raion/features/data/models/profile_model.dart';

abstract class ProfileRepository {
  Future<void> createProfile(ProfileModel profile);
  Future<ProfileModel?> getProfile(String userId);
  Future<void> updateProfile(String userId, Map<String, dynamic> profileData);
}
