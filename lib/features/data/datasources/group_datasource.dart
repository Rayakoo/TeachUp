import 'package:supabase_flutter/supabase_flutter.dart';

class GroupDatasource {
  final supabaseClient = Supabase.instance.client;

  SupabaseClient get client => supabaseClient;

  Future<String?> findLocationGroup({
    required String tipe,
    required String provinsi,
    String? kota,
  }) async {
    final query = client
        .from('groups')
        .select()
        .eq('tipe', tipe)
        .eq('provinsi', provinsi);
    if (kota != null) query.eq('kota', kota);
    final data = await query.maybeSingle();
    return data?['id'] as String?;
  }

  Future<void> joinGroup({
    required String userId,
    required String groupId,
  }) async {
    await client.from('group_memberships').upsert({
      'user_id': userId,
      'group_id': groupId,
    }, onConflict: 'user_id,group_id');
  }

  Future<List<Map<String, dynamic>>> getUserGroups(String userId) async {
    final data = await client
        .from('group_memberships')
        .select('group_id, groups(nama_grup)')
        .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<List<Map<String, dynamic>>> getGroupRecommendations(
    String userId,
  ) async {
    final data = await client
        .from('group_recommendations')
        .select()
        .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<List<Map<String, dynamic>>> getGroupChats(String groupId) async {
    final data = await client
        .from('group_chats')
        .select('message, user_id, created_at, nama') // <-- tambahkan nama
        .eq('group_id', groupId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> sendGroupChat({
    required String groupId,
    required String userId,
    required String message,
    required String nama,
  }) async {
    await client.from('group_chats').insert({
      'group_id': groupId,
      'user_id': userId,
      'message': message,
      'nama': nama, // <-- simpan nama ke table
    });
  }
}
