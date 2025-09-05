import '../repositories/ai_session_repository.dart';

class CreateAiSession {
  final AiSessionRepository repository;
  CreateAiSession(this.repository);

  Future<void> call(Map<String, dynamic> data) async {
    await repository.createSession(data);
  }
}

class GetAiSessions {
  final AiSessionRepository repository;
  GetAiSessions(this.repository);

  Future<List<Map<String, dynamic>>> call(String userId) async {
    return await repository.getSessions(userId);
  }
}

class UpdateAiSession {
  final AiSessionRepository repository;
  UpdateAiSession(this.repository);

  Future<void> call(String sessionId, Map<String, dynamic> data) async {
    await repository.updateSession(sessionId, data);
  }
}

class DeleteAiSession {
  final AiSessionRepository repository;
  DeleteAiSession(this.repository);

  Future<void> call(String sessionId) async {
    await repository.deleteSession(sessionId);
  }
}
