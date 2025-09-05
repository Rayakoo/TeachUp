abstract class AiMessageRepository {
  Future<void> sendMessage(Map<String, dynamic> data);
  Future<List<Map<String, dynamic>>> getMessages(String sessionId);
  Future<void> deleteMessages(String sessionId);
}
