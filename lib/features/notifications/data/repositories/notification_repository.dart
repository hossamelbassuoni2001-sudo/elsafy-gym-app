import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../models/app_notification.dart';

abstract class NotificationRepository {
  Stream<List<AppNotification>> watchMyNotifications(AppUser user);
  Stream<List<AppNotification>> watchAllNotifications();
  Stream<List<AppUser>> watchAllActiveUsers();

  Future<void> sendNotification({
    required String title,
    required String body,
    required NotificationAudience audience,
    AppUser? targetUser,
    required String createdBy,
    required String createdByName,
  });

  Future<void> markAsRead({
    required String notificationId,
    required String uid,
  });

  Future<void> markAllAsRead({
    required List<String> notificationIds,
    required String uid,
  });
}

class FirebaseNotificationRepository implements NotificationRepository {
  FirebaseNotificationRepository(this._firestore);

  final FirebaseFirestore _firestore;

  AppNotification _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    final createdAt = data['createdAt'];
    if (createdAt is Timestamp) {
      data['createdAt'] = createdAt.toDate().toIso8601String();
    }
    return AppNotification.fromJson(data);
  }

  @override
  Stream<List<AppNotification>> watchMyNotifications(AppUser user) {
    if (user.role == UserRole.admin) {
      return watchAllNotifications();
    }
    final keys = AppNotification.audienceKeysForUser(user);
    return _firestore
        .collection(FirestoreCollections.notifications)
        .where('audienceKeys', arrayContainsAny: keys)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.createdAt ?? DateTime(2000))
            .compareTo(a.createdAt ?? DateTime(2000)),
      );
      return list;
    });
  }

  @override
  Stream<List<AppNotification>> watchAllNotifications() {
    return _firestore
        .collection(FirestoreCollections.notifications)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.createdAt ?? DateTime(2000))
            .compareTo(a.createdAt ?? DateTime(2000)),
      );
      return list;
    });
  }

  @override
  Stream<List<AppUser>> watchAllActiveUsers() {
    return _firestore
        .collection(FirestoreCollections.users)
        .where('active', isEqualTo: true)
        .snapshots()
        .map((snap) {
      final users = snap.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['uid'] = doc.id;
        final subEnd = data['subscriptionEndDate'];
        if (subEnd is Timestamp) {
          data['subscriptionEndDate'] = subEnd.toDate().toIso8601String();
        }
        return AppUser.fromJson(data);
      }).toList();
      users.sort((a, b) => a.name.compareTo(b.name));
      return users;
    });
  }

  @override
  Future<void> sendNotification({
    required String title,
    required String body,
    required NotificationAudience audience,
    AppUser? targetUser,
    required String createdBy,
    required String createdByName,
  }) async {
    final trimmedTitle = title.trim();
    final trimmedBody = body.trim();
    if (trimmedTitle.isEmpty || trimmedBody.isEmpty) {
      throw const ValidationFailure('Title and message are required.');
    }
    if (audience == NotificationAudience.user && targetUser == null) {
      throw const ValidationFailure('Please select a recipient.');
    }

    final keys = AppNotification.buildAudienceKeys(
      audience: audience,
      targetUserId: targetUser?.uid,
    );

    final ref = _firestore.collection(FirestoreCollections.notifications).doc();
    await ref.set({
      'id': ref.id,
      'title': trimmedTitle,
      'body': trimmedBody,
      'audienceType': audience.value,
      'audienceKeys': keys,
      'targetUserId': targetUser?.uid,
      'targetUserName': targetUser?.name,
      'createdBy': createdBy,
      'createdByName': createdByName,
      'createdAt': FieldValue.serverTimestamp(),
      'readBy': <String>[],
    });
  }

  @override
  Future<void> markAsRead({
    required String notificationId,
    required String uid,
  }) async {
    await _firestore
        .collection(FirestoreCollections.notifications)
        .doc(notificationId)
        .update({
      'readBy': FieldValue.arrayUnion([uid]),
    });
  }

  @override
  Future<void> markAllAsRead({
    required List<String> notificationIds,
    required String uid,
  }) async {
    if (notificationIds.isEmpty) return;
    final batch = _firestore.batch();
    for (final id in notificationIds) {
      final ref =
          _firestore.collection(FirestoreCollections.notifications).doc(id);
      batch.update(ref, {
        'readBy': FieldValue.arrayUnion([uid]),
      });
    }
    await batch.commit();
  }
}

class UnconfiguredNotificationRepository implements NotificationRepository {
  @override
  Stream<List<AppNotification>> watchMyNotifications(AppUser user) =>
      Stream.value(const []);

  @override
  Stream<List<AppNotification>> watchAllNotifications() =>
      Stream.value(const []);

  @override
  Stream<List<AppUser>> watchAllActiveUsers() => Stream.value(const []);

  @override
  Future<void> sendNotification({
    required String title,
    required String body,
    required NotificationAudience audience,
    AppUser? targetUser,
    required String createdBy,
    required String createdByName,
  }) async {
    throw const UnknownFailure('Firebase is not configured.');
  }

  @override
  Future<void> markAsRead({
    required String notificationId,
    required String uid,
  }) async {}

  @override
  Future<void> markAllAsRead({
    required List<String> notificationIds,
    required String uid,
  }) async {}
}

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredNotificationRepository();
  }
  return FirebaseNotificationRepository(FirebaseFirestore.instance);
});
