abstract class GroupMembershipRepository {
  Future<void> joinGroup(String userId, String groupId);
  Future<void> leaveGroup(String userId, String groupId);
  Future<List<Map<String, dynamic>>> getUserGroups(String userId);
  Future<List<Map<String, dynamic>>> getGroupMembers(String groupId);
}
