import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hackjam_raion/features/presentation/provider/group_chat_provider.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';

class GroupChatScreen extends StatefulWidget {
  final String groupId;
  final String userId;
  const GroupChatScreen({Key? key, required this.groupId, required this.userId})
    : super(key: key);

  @override
  State<GroupChatScreen> createState() => _GroupChatScreenState();
}

class _GroupChatScreenState extends State<GroupChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  int _lastMessageCount = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        Provider.of<GroupChatProvider>(context, listen: false).loadMessages();
      }
    });
  }

  void _scrollToBottom() {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GroupChatProvider>(context);

    // Scroll hanya jika ada pesan baru
    if (provider.messages.length != _lastMessageCount) {
      _lastMessageCount = provider.messages.length;
      _scrollToBottom();
    }

    return Scaffold(
      backgroundColor: AppColors.blu50,
      appBar: AppBar(
        title: const Text('Chat Komunitas'),
        backgroundColor: AppColors.blu500,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: provider.messages.length,
              itemBuilder: (context, idx) {
                final msg = provider.messages[idx];
                final isMe = msg['user_id'] == widget.userId;
                final userNama = msg['nama'] ?? '-';
                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isMe ? AppColors.blu500 : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(isMe ? 12 : 0),
                        topRight: Radius.circular(isMe ? 0 : 12),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              userNama,
                              style: TextStyle(
                                color: AppColors.blu700,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        Text(
                          msg['message'] ?? '',
                          style: TextStyle(
                            color: isMe ? Colors.white : AppColors.blu700,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (provider.loading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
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
                              await provider.sendMessage(text);
                              _controller.clear();
                            }
                          },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
