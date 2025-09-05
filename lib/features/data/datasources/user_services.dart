import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/data/datasources/group_datasource.dart';

class UserDataService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      final data =
          await _client
              .from('profiles')
              .select()
              .eq('id', userId)
              .maybeSingle();
      return data;
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  Future<void> updateUser(String userId, Map<String, dynamic> userData) async {
    try {
      await _client.from('profiles').update(userData).eq('id', userId);
      print('User data updated successfully.');
    } catch (e) {
      print('Error updating user data: $e');
    }
  }

  Future<void> insertEmptyUserSekolahRows(String userId, int jumlah) async {
    final rows = List.generate(jumlah, (_) => {'user_id': userId});
    await _client.from('user_sekolah').insert(rows);
  }

  Future<List<Map<String, dynamic>>> getUserSekolahRows(String userId) async {
    final data = await _client
        .from('user_sekolah')
        .select()
        .eq('user_id', userId)
        .order('created_at');
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> updateUserSekolahRow(
    String rowId,
    Map<String, dynamic> sekolahData,
  ) async {
    await _client.from('user_sekolah').update(sekolahData).eq('id', rowId);
  }

  Future<String?> insertUserSekolahRow({
    required String userId,
    required String jenjang,
    required String namaSekolah,
    required String kota,
    required String provinsi,
    required List<String> mapel,
  }) async {
    try {
      final mapelStr = mapel.join(','); // store as comma separated string
      final response =
          await _client
              .from('user_sekolah')
              .insert({
                'user_id': userId,
                'jenjang': jenjang,
                'nama_sekolah': namaSekolah,
                'kota': kota,
                'provinsi': provinsi,
                'mapel': mapelStr,
              })
              .select()
              .single();
      return response['id'] as String?;
    } catch (e) {
      print('Error inserting user_sekolah: $e');
      return null;
    }
  }

  Future<void> insertUserSekolahMapelRows({
    required String userSekolahId,
    required List<String> mapel,
  }) async {
    try {
      final rows =
          mapel
              .map((m) => {'user_sekolah_id': userSekolahId, 'mapel': m})
              .toList();
      await _client.from('user_sekolah_mapel').insert(rows);
    } catch (e) {
      print('Error inserting user_sekolah_mapel: $e');
    }
  }

  Future<void> autoJoinGroupsOnRegister({
    required String userId,
    required String provinsi,
    required String kota,
  }) async {
    final groupDatasource = GroupDatasource();
    // Cari grup provinsi
    final provGroupId = await groupDatasource.client
        .from('groups')
        .select('id')
        .eq('tipe', 'lokasi')
        .eq('provinsi', provinsi)
        .maybeSingle()
        .then((data) => data?['id'] as String?);
    if (provGroupId != null) {
      await groupDatasource.joinGroup(userId: userId, groupId: provGroupId);
    }
    // Cari grup kota
    final kotaGroupId = await groupDatasource.client
        .from('groups')
        .select('id')
        .eq('tipe', 'lokasi')
        .eq('provinsi', provinsi)
        .eq('kota', kota)
        .maybeSingle()
        .then((data) => data?['id'] as String?);
    if (kotaGroupId != null) {
      await groupDatasource.joinGroup(userId: userId, groupId: kotaGroupId);
    }
  }
}
