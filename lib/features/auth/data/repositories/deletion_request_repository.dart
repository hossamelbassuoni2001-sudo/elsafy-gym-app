import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../models/app_user.dart';
import '../models/deletion_request.dart';

abstract class DeletionRequestRepository {
  Stream<DeletionRequest?> watchMyRequest(String uid);
  Stream<List<DeletionRequest>> watchAllRequests();

  Future<void> submitRequest({
    required AppUser user,
    required String reason,
  });

  Future<void> updateStatus({
    required String requestId,
    required DeletionRequestStatus status,
    required String adminUid,
  });
}

class FirebaseDeletionRequestRepository implements DeletionRequestRepository {
  FirebaseDeletionRequestRepository(this._firestore);

  final FirebaseFirestore _firestore;

  DeletionRequest _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    for (final key in ['requestedAt', 'reviewedAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return DeletionRequest.fromMap(doc.id, data);
  }

  @override
  Stream<DeletionRequest?> watchMyRequest(String uid) {
    return _firestore
        .collection(FirestoreCollections.deletionRequests)
        .doc(uid)
        .snapshots()
        .map((doc) => doc.exists && doc.data() != null ? _fromDoc(doc) : null);
  }

  @override
  Stream<List<DeletionRequest>> watchAllRequests() {
    return _firestore
        .collection(FirestoreCollections.deletionRequests)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.requestedAt ?? DateTime(2000))
            .compareTo(a.requestedAt ?? DateTime(2000)),
      );
      return list;
    });
  }

  @override
  Future<void> submitRequest({
    required AppUser user,
    required String reason,
  }) async {
    await _firestore
        .collection(FirestoreCollections.deletionRequests)
        .doc(user.uid)
        .set({
      'id': user.uid,
      'userId': user.uid,
      'userName': user.name,
      'userEmail': user.email,
      'reason': reason.trim(),
      'status': DeletionRequestStatus.pending.value,
      'requestedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateStatus({
    required String requestId,
    required DeletionRequestStatus status,
    required String adminUid,
  }) async {
    await _firestore
        .collection(FirestoreCollections.deletionRequests)
        .doc(requestId)
        .update({
      'status': status.value,
      'reviewedBy': adminUid,
      'reviewedAt': FieldValue.serverTimestamp(),
    });
  }
}

class UnconfiguredDeletionRequestRepository
    implements DeletionRequestRepository {
  @override
  Stream<DeletionRequest?> watchMyRequest(String uid) => Stream.value(null);

  @override
  Stream<List<DeletionRequest>> watchAllRequests() => Stream.value(const []);

  @override
  Future<void> submitRequest({
    required AppUser user,
    required String reason,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> updateStatus({
    required String requestId,
    required DeletionRequestStatus status,
    required String adminUid,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }
}

final deletionRequestRepositoryProvider =
    Provider<DeletionRequestRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredDeletionRequestRepository();
  }
  return FirebaseDeletionRequestRepository(FirebaseFirestore.instance);
});
