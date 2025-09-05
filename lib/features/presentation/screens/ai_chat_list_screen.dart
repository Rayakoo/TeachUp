import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hackjam_raion/features/presentation/provider/ai_chat_provider.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';

class AiChatListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AiChatProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.blu50,
      appBar: AppBar(
        title: Text('AI Chat'),
        backgroundColor: AppColors.blu500,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () async {
              await provider.createSession();
              context.push('/ai-chat/${provider.activeSessionId}');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: provider.sessions.length,
          itemBuilder: (context, idx) {
            final session = provider.sessions[idx];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              color: AppColors.blu100,
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 3,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                title: Text(
                  session['title'] ?? 'New Chat',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.blu700,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  session['created_at'] ?? '',
                  style: TextStyle(color: AppColors.blu600),
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: AppColors.error500, size: 22),
                  onPressed: () async {
                    await provider.deleteSession(session['id']);
                  },
                ),
                onTap: () {
                  provider.loadMessages(session['id']);
                  context.push('/ai-chat/${session['id']}');
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
