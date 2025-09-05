abstract class GroupChatRepository {
  Future<void> sendGroupMessage(Map<String, dynamic> data);
  Future<List<Map<String, dynamic>>> getGroupMessages(String groupId);
}
