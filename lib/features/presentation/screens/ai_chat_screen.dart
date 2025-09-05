import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hackjam_raion/features/presentation/provider/ai_chat_provider.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';

class AiChatScreen extends StatefulWidget {
  final String sessionId;
  final String userNama;
  final List<Map<String, dynamic>> sekolah;
  final String jwt;
  const AiChatScreen({
    Key? key,
    required this.sessionId,
    required this.userNama,
    required this.sekolah,
    required this.jwt,
  }) : super(key: key);

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    Provider.of<AiChatProvider>(
      context,
      listen: false,
    ).loadMessages(widget.sessionId);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AiChatProvider>(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    return Scaffold(
      backgroundColor: AppColors.blu50,
      appBar: AppBar(
        title: Text('TeachUp ChatBot'),
        backgroundColor: AppColors.blu500,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.history, color: AppColors.blu100),
            onPressed: () {
              context.push('/ai-chat-list');
            },
          ),
        ],
      ),
      body: Container(
        color: AppColors.blu50,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                itemCount: provider.messages.length,
                itemBuilder: (context, idx) {
                  final msg = provider.messages[idx];
                  final isUser = msg['role'] == 'user';
                  final isAssistant = msg['role'] == 'assistant';
                  return Align(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isUser ? AppColors.blu500 : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(isUser ? 12 : 0),
                          topRight: Radius.circular(isUser ? 0 : 12),
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        msg['message'] ?? '',
                        style: TextStyle(
                          color: isUser ? Colors.white : AppColors.blu700,
                          fontWeight:
                              isAssistant ? FontWeight.w500 : FontWeight.normal,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (provider.loading)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircularProgressIndicator(color: AppColors.blu500),
              ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Tulis pesan...',
                        filled: true,
                        fillColor: AppColors.blu100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: AppColors.blu500),
                    onPressed:
                        provider.loading
                            ? null
                            : () async {
                              final text = _controller.text.trim();
                              if (text.isNotEmpty) {
                                await provider.sendMessage(
                                  message: text,
                                  userNama: widget.userNama,
                                  sekolah: widget.sekolah,
                                  jwt: widget.jwt,
                                );
                                _controller.clear();
                                _scrollToBottom();
                              }
                            },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
