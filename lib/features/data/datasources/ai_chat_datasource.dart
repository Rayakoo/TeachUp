import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AiChatDatasource {
  final SupabaseClient _client = Supabase.instance.client;

  Future<String?> createSession(String userId) async {
    final response =
        await _client
            .from('ai_sessions')
            .insert({'user_id': userId})
            .select()
            .single();
    return response['id'] as String?;
  }

  Future<List<Map<String, dynamic>>> listSessions(String userId) async {
    final data = await _client
        .from('ai_sessions')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> renameSession(String sessionId, String title) async {
    await _client
        .from('ai_sessions')
        .update({'title': title})
        .eq('id', sessionId);
  }

  Future<void> deleteSession(String sessionId) async {
    await _client.from('ai_messages').delete().eq('session_id', sessionId);
    await _client.from('ai_sessions').delete().eq('id', sessionId);
  }

  Future<String?> sendUserMessage(String sessionId, String message) async {
    final response =
        await _client
            .from('ai_messages')
            .insert({
              'session_id': sessionId,
              'role': 'user',
              'message': message,
            })
            .select()
            .single();
    return response['id'] as String?;
  }

  Future<List<Map<String, dynamic>>> getMessages(String sessionId) async {
    final data = await _client
        .from('ai_messages')
        .select()
        .eq('session_id', sessionId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<String?> sendToGeminiEdge({
    required String sessionId,
    required String userPrompt,
    required String userNama,
    required List<Map<String, dynamic>> sekolah,
    required String jwt,
  }) async {
    final url =
        'https://ducyqdrlwriqdhhhobum.supabase.co/functions/v1/chat-gemini';
    final response = await http.post(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $jwt',
      },
      body: jsonEncode({
        'session_id': sessionId,
        'user_prompt': userPrompt,
        'userNama': userNama,
        'sekolah': sekolah,
      }),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['reply'] as String?;
    } else {
      return null;
    }
  }

  Future<void> insertAiMessage({
    required String sessionId,
    required String role,
    required String message,
  }) async {
    await _client.from('ai_messages').insert({
      'session_id': sessionId,
      'role': role,
      'message': message,
    });
  }
}
