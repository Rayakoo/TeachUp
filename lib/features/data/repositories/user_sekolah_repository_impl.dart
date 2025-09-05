import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:hackjam_raion/features/domain/repositories/user_sekolah_repository.dart';

class UserSekolahRepositoryImpl implements UserSekolahRepository {
  final SupabaseClient _client = Supabase.instance.client;

  @override
  Future<void> createUserSekolahRows(String userId, int jumlah) async {
    final rows = List.generate(jumlah, (_) => {'user_id': userId});
    await _client.from('user_sekolah').insert(rows);
  }

  @override
  Future<List<Map<String, dynamic>>> getUserSekolahRows(String userId) async {
    final result = await _client
        .from('user_sekolah')
        .select()
        .eq('user_id', userId)
        .order('created_at');
    return List<Map<String, dynamic>>.from(result);
  }

  @override
  Future<void> updateUserSekolahRow(
    String rowId,
    Map<String, dynamic> sekolahData,
  ) async {
    await _client.from('user_sekolah').update(sekolahData).eq('id', rowId);
  }

  @override
  Future<void> createUserSekolahRow(
    String userId,
    String jenjang,
    String mapel,
    String namaSekolah,
    String kota,
    String provinsi,
  ) async {
    await _client.from('user_sekolah').insert({
      'user_id': userId,
      'jenjang': jenjang,
      'mapel': mapel,
      'nama_sekolah': namaSekolah,
      'kota': kota,
      'provinsi': provinsi,
    });
  }
}
