import 'package:flutter/material.dart';
import 'package:hackjam_raion/features/data/datasources/group_datasource.dart';

class GroupChatProvider extends ChangeNotifier {
  final GroupDatasource datasource;
  final String groupId;
  final String userId;

  List<Map<String, dynamic>> messages = [];
  bool loading = false;
  bool _initialized = false;

  GroupChatProvider({
    required this.datasource,
    required this.groupId,
    required this.userId,
  });

  Future<void> loadMessages() async {
    if (_initialized) return;
    _initialized = true;

    loading = true;
    notifyListeners();
    try {
      final data = await datasource.getGroupChats(groupId);
      messages
        ..clear()
        ..addAll(data);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage(String text) async {
    loading = true;
    notifyListeners();
    try {
      // Ambil nama user dari tabel profile (seperti di profile screen)
      String nama = '-';
      final userId = this.userId;
      final profileData =
          await datasource.supabaseClient
              .from('profiles')
              .select('nama')
              .eq('id', userId)
              .maybeSingle();
      if (profileData != null && profileData['nama'] != null) {
        nama = profileData['nama'];
      }
      await datasource.sendGroupChat(
        groupId: groupId,
        userId: userId,
        message: text,
        nama: nama,
      );
      final data = await datasource.getGroupChats(groupId);
      messages
        ..clear()
        ..addAll(data);
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
