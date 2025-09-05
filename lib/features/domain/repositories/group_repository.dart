abstract class GroupRepository {
  Future<void> createGroup(Map<String, dynamic> data);
  Future<List<Map<String, dynamic>>> getGroups({String? filter});
  Future<Map<String, dynamic>?> getGroupDetail(String groupId);
}
