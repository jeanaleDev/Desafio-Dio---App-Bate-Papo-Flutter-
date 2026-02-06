import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/core/providers/firebase_providers.dart';
import 'package:projeto_chat_batepapo/presentation/controllers/messages_provider.dart';
import 'package:projeto_chat_batepapo/presentation/widgets/message_bubble.dart';

class ChatPage extends ConsumerStatefulWidget {
  final String roomId;
  final String roomName;

  const ChatPage({super.key, required this.roomId, required this.roomName});
  @override
  ConsumerState<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final chatService = ref.watch(chatServiceProvider);
    final messagesAsync = ref.watch(messageProvider(widget.roomId));
    final authAsync = ref.watch(authUserProvider);
    final currentUser = authAsync.value;

    return Scaffold(
      appBar: AppBar(title: Text(widget.roomName)),
      body: Container(
        decoration: BoxDecoration(color: Color(0xFF00631E)),
        child: Column(
          children: [
            Expanded(
              child: messagesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Text("Erro: $err"),
                data: (snapshot) {
                  final messages = snapshot.docs;
                  return ListView.builder(
                    reverse: true,
                    itemCount: messages.length,
                    itemBuilder: (_, index) {
                      final data =
                          messages[index].data() as Map<String, dynamic>;
                      return MessageBubble(
                        text: data['text'] ?? '',
                        userName: data['userName'] ?? '',
                        isMe: data['userId'] == currentUser?.uid,
                      );
                    },
                  );
                },
              ),
            ),
            authAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(8),
                child: CircularProgressIndicator(),
              ),
              error: (e, _) => Text("Erro auth: $e"),
              data: (user) {
                if (user == null) {
                  return const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Usuário não autenticado"),
                  );
                }

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),

                  color: Color(0xFF00631E),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                            hintText: 'Mensagem',
                            filled: true,
                            fillColor: Color(0xFFA0E474),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 6),
                      CircleAvatar(
                        backgroundColor: Colors.lightGreen,
                        child: IconButton(
                          icon: const Icon(Icons.send),
                          onPressed: () {
                            if (controller.text.trim().isEmpty) return;

                            chatService.sendMessage(
                              roomId: widget.roomId,
                              text: controller.text.trim(),
                              userName: "Anônimo",
                              userId: user.uid,
                            );

                            controller.clear();
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
