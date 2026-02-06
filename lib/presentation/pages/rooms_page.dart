import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/presentation/controllers/rooms_provider.dart';
import 'package:projeto_chat_batepapo/presentation/pages/chat_page.dart';

class RoomsPage extends ConsumerWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roomsAsync = ref.watch(roomsProvider);
    return Scaffold(
      backgroundColor: Color(0xFF00631E),
      appBar: AppBar(centerTitle: true, title: Text("Rooms")),

      body: roomsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Erro:$err")),
        data: (snaphot) {
          final rooms = snaphot.docs;
          if (rooms.isEmpty) {
            return const Center(child: Text("Nenhuma sala encontrada"));
          }

          return ListView.builder(
            itemCount: rooms.length,
            itemBuilder: (_, index) {
              final doc = rooms[index];
              final data = doc.data() as Map<String, dynamic>;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  elevation: 4,
                  child: ListTile(
                    title: Text(data['name'] ?? 'Sala sem nome'),
                    leading: Icon(Icons.chat),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ChatPage(roomId: doc.id, roomName: data['name']),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
