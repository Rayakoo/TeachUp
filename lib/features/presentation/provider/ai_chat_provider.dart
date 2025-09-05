import 'package:flutter/material.dart';
import 'package:hackjam_raion/features/data/datasources/ai_chat_datasource.dart';

class AiChatProvider extends ChangeNotifier {
  final AiChatDatasource datasource;
  final String userId;
  String? activeSessionId;
  List<Map<String, dynamic>> sessions = [];
  List<Map<String, dynamic>> messages = [];
  bool loading = false;

  AiChatProvider({required this.datasource, required this.userId});

  Future<void> loadSessions() async {
    sessions = await datasource.listSessions(userId);
    notifyListeners();
  }

  Future<void> createSession() async {
    final sessionId = await datasource.createSession(userId);
    await loadSessions();
    activeSessionId = sessionId;
    messages = [];
    notifyListeners();
  }

  Future<void> deleteSession(String sessionId) async {
    await datasource.deleteSession(sessionId);
    await loadSessions();
    if (activeSessionId == sessionId) {
      activeSessionId = null;
      messages = [];
    }
    notifyListeners();
  }

  Future<void> renameSession(String sessionId, String title) async {
    await datasource.renameSession(sessionId, title);
    await loadSessions();
    notifyListeners();
  }

  Future<void> loadMessages(String sessionId) async {
    activeSessionId = sessionId;
    messages = await datasource.getMessages(sessionId);
    notifyListeners();
  }

  Future<void> sendMessage({
    required String message,
    required String userNama,
    required List<Map<String, dynamic>> sekolah,
    required String jwt,
  }) async {
    if (activeSessionId == null) return;
    loading = true;
    notifyListeners();
    await datasource.sendUserMessage(activeSessionId!, message);
    final aiReply = await datasource.sendToGeminiEdge(
      sessionId: activeSessionId!,
      userPrompt: message,
      userNama: userNama,
      sekolah: sekolah,
      jwt: jwt,
    );
    // Insert AI reply to DB if not null
    if (aiReply != null && aiReply.isNotEmpty) {
      await datasource.insertAiMessage(
        sessionId: activeSessionId!,
        role: 'assistant',
        message: aiReply,
      );
    }
    await loadMessages(activeSessionId!);
    loading = false;
    notifyListeners();
  }
}
