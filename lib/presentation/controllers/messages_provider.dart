import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/core/providers/firebase_providers.dart';

final messageProvider = StreamProvider.family<QuerySnapshot, String>((
  ref,
  roomId,
) {
  final service = ref.watch(chatServiceProvider);
  return service.getMessages(roomId);
});
