import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/data/models/profile_model.dart';

class SupabaseAuthService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<ProfileModel> register(
    String email,
    String password,
    String nama, {
    String? profilePicture,
  }) async {
    // Step 1: Supabase Auth
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw Exception('User registration failed');
    }

    // Step 2: Insert profiles
    final profile = ProfileModel(
      id: user.id,
      nama: nama,
      profilePicture: profilePicture,
      createdAt: DateTime.now(),
    );
    await _client.from('profiles').insert(profile.toJson());

    // Step 3: Return profile
    return profile;
  }

  Future<ProfileModel> login(String email, String password) async {
    // Step 1: Supabase Auth
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) {
      throw Exception('User login failed');
    }

    // Step 2: Query profiles
    final profileData =
        await _client.from('profiles').select().eq('id', user.id).single();
    return ProfileModel.fromJson(profileData);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<bool> accountExists(String email) async {
    final result =
        await _client
            .from('users')
            .select('email')
            .eq('email', email)
            .maybeSingle();
    return result != null;
  }
}
