import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_chat_batepapo/data/services/auth_service.dart';
import 'package:projeto_chat_batepapo/data/services/chat_service.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

final firestoreProvider = Provider<FirebaseFirestore>(
  (ref) => FirebaseFirestore.instance,
);
final chatServiceProvider = Provider<ChatService>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return ChatService(firestore);
});

final authUserProvider = StreamProvider<User?>((ref) {
  final auth = ref.watch(firebaseAuthProvider);
  return auth.authStateChanges();
});
final authServiceProvider = Provider((ref) {
  final auth = ref.watch(firebaseAuthProvider);
  return AuthService(auth);
});
