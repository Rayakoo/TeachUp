import 'package:flutter/material.dart';
import 'package:hackjam_raion/features/data/datasources/group_datasource.dart';

class GroupProvider extends ChangeNotifier {
  final GroupDatasource datasource;
  final String userId;
  List<Map<String, dynamic>> userGroups = [];
  List<Map<String, dynamic>> recommendations = [];

  GroupProvider({required this.datasource, required this.userId});

  Future<void> loadGroups() async {
    userGroups = await datasource.getUserGroups(userId);
    recommendations = await datasource.getGroupRecommendations(userId);
    notifyListeners();
  }

  Future<void> joinGroup(String groupId) async {
    await datasource.joinGroup(userId: userId, groupId: groupId);
    await loadGroups();
  }
}
