import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/presentation/pages/rooms_page.dart';

class EnterNamepage extends ConsumerStatefulWidget {
  const EnterNamepage({super.key});

  @override
  ConsumerState<EnterNamepage> createState() => _EnterNamepageState();
}

class _EnterNamepageState extends ConsumerState<EnterNamepage> {
  final userCtrl = TextEditingController();

  @override
  void dispose() {
    userCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF00631E),
      appBar: AppBar(centerTitle: true, title: const Text("Entre no chat")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: userCtrl,
                    decoration: const InputDecoration(
                      hintText: 'Nome ou apelido',
                      filled: true,
                      fillColor: Color(0xFF8bc34a),
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8BC34A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      if (userCtrl.text.isEmpty) return;

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const RoomsPage()),
                      );
                    },
                    child: const Text("Entrar"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
