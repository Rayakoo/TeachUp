import '../repositories/group_chat_repository.dart';

class SendGroupMessage {
  final GroupChatRepository repository;
  SendGroupMessage(this.repository);

  Future<void> call(Map<String, dynamic> data) async {
    await repository.sendGroupMessage(data);
  }
}

class GetGroupMessages {
  final GroupChatRepository repository;
  GetGroupMessages(this.repository);

  Future<List<Map<String, dynamic>>> call(String groupId) async {
    return await repository.getGroupMessages(groupId);
  }
}
