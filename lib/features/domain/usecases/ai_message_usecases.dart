import '../repositories/ai_message_repository.dart';

class SendAiMessage {
  final AiMessageRepository repository;
  SendAiMessage(this.repository);

  Future<void> call(Map<String, dynamic> data) async {
    await repository.sendMessage(data);
  }
}

class GetAiMessages {
  final AiMessageRepository repository;
  GetAiMessages(this.repository);

  Future<List<Map<String, dynamic>>> call(String sessionId) async {
    return await repository.getMessages(sessionId);
  }
}

class DeleteAiMessages {
  final AiMessageRepository repository;
  DeleteAiMessages(this.repository);

  Future<void> call(String sessionId) async {
    await repository.deleteMessages(sessionId);
  }
}
