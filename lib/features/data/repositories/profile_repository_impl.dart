import 'package:hackjam_raion/features/data/datasources/user_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/data/models/profile_model.dart';
import 'package:hackjam_raion/features/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final SupabaseClient _client = Supabase.instance.client;

  ProfileRepositoryImpl(UserDataService userDataService);

  @override
  Future<void> createProfile(ProfileModel profile) async {
    await _client.from('profiles').insert(profile.toJson());
  }

  @override
  Future<ProfileModel?> getProfile(String userId) async {
    final data =
        await _client.from('profiles').select().eq('id', userId).maybeSingle();
    if (data == null) return null;
    return ProfileModel.fromJson(data);
  }

  @override
  Future<void> updateProfile(
    String userId,
    Map<String, dynamic> profileData,
  ) async {
    await _client.from('profiles').update(profileData).eq('id', userId);
  }
}
