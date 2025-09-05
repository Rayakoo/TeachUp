import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/domain/repositories/user_sekolah_mapel_repository.dart';

class UserSekolahMapelRepositoryImpl implements UserSekolahMapelRepository {
  final SupabaseClient _client = Supabase.instance.client;

  @override
  Future<void> createUserSekolahMapel(
    String userSekolahId,
    String mapel,
  ) async {
    await _client.from('user_sekolah_mapel').insert({
      'user_sekolah_id': userSekolahId,
      'mapel': mapel,
    });
  }

  @override
  Future<List<Map<String, dynamic>>> getUserSekolahMapel(
    String userSekolahId,
  ) async {
    final data = await _client
        .from('user_sekolah_mapel')
        .select()
        .eq('user_sekolah_id', userSekolahId)
        .order('created_at');
    return List<Map<String, dynamic>>.from(data);
  }

  @override
  Future<void> deleteUserSekolahMapel(String id) async {
    await _client.from('user_sekolah_mapel').delete().eq('id', id);
  }
}
