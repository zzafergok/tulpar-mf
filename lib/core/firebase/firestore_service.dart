import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

/// Cloud Firestore erişimini soyutlayan servis sözleşmesi.
abstract interface class FirestoreService {
  bool get isAvailable;

  Future<Map<String, dynamic>?> getUserProfile(String userId);

  Future<void> upsertUserProfile({
    required String userId,
    required Map<String, dynamic> data,
  });

  Future<void> deleteUserProfile(String userId);
}

class FirebaseFirestoreService implements FirestoreService {
  FirebaseFirestoreService([FirebaseFirestore? firestore])
    : _firestore = firestore;

  final FirebaseFirestore? _firestore;

  @override
  bool get isAvailable => _firestore != null || Firebase.apps.isNotEmpty;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  @override
  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    if (!isAvailable) return null;
    final snapshot = await _users.doc(userId).get();
    return snapshot.data();
  }

  @override
  Future<void> upsertUserProfile({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    if (!isAvailable) return;
    await _users.doc(userId).set({
      ...data,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> deleteUserProfile(String userId) async {
    if (!isAvailable) return;
    await _users.doc(userId).delete();
  }
}

class NoopFirestoreService implements FirestoreService {
  const NoopFirestoreService();

  @override
  bool get isAvailable => false;

  @override
  Future<Map<String, dynamic>?> getUserProfile(String userId) async => null;

  @override
  Future<void> upsertUserProfile({
    required String userId,
    required Map<String, dynamic> data,
  }) async {}

  @override
  Future<void> deleteUserProfile(String userId) async {}
}
