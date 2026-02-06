import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final FirebaseFirestore _firestore;

  ChatService(this._firestore);

  Stream<QuerySnapshot> getRooms() {
    return _firestore.collection('rooms').orderBy('createdAt').snapshots();
  }

  Stream<QuerySnapshot> getMessages(String roomId) {
    print("ouvindo mensagens da sala: $roomId");
    return _firestore
        .collection('rooms')
        .doc(roomId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> sendMessage({
    required String roomId,
    required String text,
    required String userName,
    required String userId,
  }) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception("Usuário não autenticado");
    }
    return _firestore
        .collection('rooms')
        .doc(roomId)
        .collection('messages')
        .add({
          'text': text,
          'userName': userName,
          'userId': userId,
          'createdAt': FieldValue.serverTimestamp(),
        });
  }
}
