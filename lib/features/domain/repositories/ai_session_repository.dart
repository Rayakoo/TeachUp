abstract class AiSessionRepository {
  Future<void> createSession(Map<String, dynamic> data);
  Future<List<Map<String, dynamic>>> getSessions(String userId);
  Future<void> updateSession(String sessionId, Map<String, dynamic> data);
  Future<void> deleteSession(String sessionId);
}
