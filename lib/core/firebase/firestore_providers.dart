import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'firestore_service.dart';

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  if (Firebase.apps.isEmpty) {
    return const NoopFirestoreService();
  }
  return FirebaseFirestoreService();
});
