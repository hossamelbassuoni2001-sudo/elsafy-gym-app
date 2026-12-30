import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/cairo_time.dart';
import '../../../../core/utils/code_generator.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../models/attendance_record.dart';

/// Repository for check-in, exit QR check-out, trainer end-session, and live presence.
abstract class AttendanceRepository {
  Stream<List<AttendanceRecord>> watchActive();
  Stream<List<AttendanceRecord>> watchToday();
  Stream<AttendanceRecord?> watchMySession(String traineeId);
  Stream<List<AttendanceRecord>> watchAttendanceByDate(String dateKey);
  Stream<String> watchExitToken();
  Stream<int> watchMaxSessionMinutes();

  Future<AttendanceRecord> checkIn({
    required String qrOrCode,
    required CheckInMethod method,
    required String trainerUid,
  });

  Future<AttendanceRecord> checkOutByExitQr({
    required String traineeId,
    required String submittedExitToken,
  });

  Future<AttendanceRecord> endSession({
    required String attendanceId,
    required String trainerUid,
  });

  Future<int> autoCloseExpiredSessions({
    required int maxSessionMinutes,
    required String actorUid,
  });

  Future<String> rotateExitToken(String adminUid);
  Future<void> updateMaxSessionMinutes(int minutes, String adminUid);
}

class FirebaseAttendanceRepository implements AttendanceRepository {
  FirebaseAttendanceRepository(this._firestore);

  final FirebaseFirestore _firestore;

  AttendanceRecord _recordFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['checkInAt', 'checkOutAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return AttendanceRecord.fromJson(data);
  }

  @override
  Stream<List<AttendanceRecord>> watchActive() {
    return _firestore
        .collection(FirestoreCollections.attendance)
        .where('status', isEqualTo: AttendanceStatus.active.value)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_recordFromDoc).toList();
      list.sort((a, b) => b.checkInAt.compareTo(a.checkInAt));
      return list;
    });
  }

  @override
  Stream<List<AttendanceRecord>> watchToday() {
    return watchAttendanceByDate(CairoTime.dateKey());
  }

  @override
  Stream<List<AttendanceRecord>> watchAttendanceByDate(String dateKey) {
    return _firestore
        .collection(FirestoreCollections.attendance)
        .where('dateKey', isEqualTo: dateKey)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_recordFromDoc).toList();
      list.sort((a, b) => b.checkInAt.compareTo(a.checkInAt));
      return list;
    });
  }

  @override
  Stream<AttendanceRecord?> watchMySession(String traineeId) {
    final docId = CairoTime.attendanceDocId(traineeId);
    return _firestore
        .collection(FirestoreCollections.attendance)
        .doc(docId)
        .snapshots()
        .map(
          (doc) => doc.exists && doc.data() != null ? _recordFromDoc(doc) : null,
        );
  }

  @override
  Stream<String> watchExitToken() {
    return _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.exitSettingsDoc)
        .snapshots()
        .map((doc) => doc.data()?['token'] as String? ?? 'EXIT-GYM-01');
  }

  @override
  Stream<int> watchMaxSessionMinutes() {
    return _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.gymSettingsDoc)
        .snapshots()
        .map(
          (doc) => (doc.data()?['maxSessionMinutes'] as num?)?.toInt() ?? 180,
        );
  }

  @override
  Future<AttendanceRecord> checkIn({
    required String qrOrCode,
    required CheckInMethod method,
    required String trainerUid,
  }) async {
    try {
      final field = method == CheckInMethod.trainerQr ? 'qrToken' : 'checkInCode';
      final userSnap = await _firestore
          .collection(FirestoreCollections.users)
          .where(field, isEqualTo: qrOrCode.trim())
          .where('role', isEqualTo: UserRole.trainee.value)
          .limit(1)
          .get();

      if (userSnap.docs.isEmpty) {
        throw AttendanceFailure(
          AttendanceErrorCode.traineeNotFound,
          'Trainee not found',
        );
      }

      final userData = Map<String, dynamic>.from(userSnap.docs.first.data());
      userData['uid'] = userSnap.docs.first.id;
      final subEndRaw = userData['subscriptionEndDate'];
      if (subEndRaw is Timestamp) {
        userData['subscriptionEndDate'] = subEndRaw.toDate().toIso8601String();
      }
      final trainee = AppUser.fromJson(userData);

      if (!trainee.active ||
          trainee.subscriptionEndDate == null ||
          trainee.subscriptionEndDate!.isBefore(DateTime.now())) {
        throw AttendanceFailure(
          AttendanceErrorCode.subscriptionExpired,
          'Subscription expired',
        );
      }

      final dateKey = CairoTime.dateKey();
      final docId = '${trainee.uid}_$dateKey';
      final docRef =
          _firestore.collection(FirestoreCollections.attendance).doc(docId);

      await _firestore.runTransaction((tx) async {
        final existing = await tx.get(docRef);
        if (existing.exists) {
          throw AttendanceFailure(
            AttendanceErrorCode.alreadyCheckedInToday,
            'Already checked in today',
          );
        }
        tx.set(docRef, {
          'id': docId,
          'dateKey': dateKey,
          'traineeId': trainee.uid,
          'traineeName': trainee.name,
          'level': (trainee.level ?? TraineeLevel.regular).value,
          'status': AttendanceStatus.active.value,
          'checkInAt': FieldValue.serverTimestamp(),
          'checkInBy': trainerUid,
          'checkInMethod': method.value,
          'checkInCode': trainee.checkInCode,
        });
      });

      final created = await docRef.get();
      if (created.exists && created.data() != null) {
        return _recordFromDoc(created);
      }
      return AttendanceRecord(
        id: docId,
        dateKey: dateKey,
        traineeId: trainee.uid,
        traineeName: trainee.name,
        level: trainee.level ?? TraineeLevel.regular,
        status: AttendanceStatus.active,
        checkInAt: DateTime.now(),
        checkInBy: trainerUid,
        checkInMethod: method,
        checkInCode: trainee.checkInCode,
      );
    } on AttendanceFailure {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'unavailable') {
        throw AttendanceFailure(AttendanceErrorCode.offline, 'No internet');
      }
      throw UnknownFailure(e.message ?? e.code);
    }
  }

  @override
  Future<AttendanceRecord> checkOutByExitQr({
    required String traineeId,
    required String submittedExitToken,
  }) async {
    try {
      final docId = CairoTime.attendanceDocId(traineeId);
      final docRef =
          _firestore.collection(FirestoreCollections.attendance).doc(docId);

      await _firestore.runTransaction((tx) async {
        final snap = await tx.get(docRef);
        if (!snap.exists || snap.data() == null) {
          throw AttendanceFailure(
            AttendanceErrorCode.noActiveSession,
            'No active session',
          );
        }
        final current = _recordFromDoc(snap);
        if (current.status != AttendanceStatus.active) {
          throw AttendanceFailure(
            AttendanceErrorCode.alreadyCheckedOut,
            'Already checked out',
          );
        }
        tx.update(docRef, {
          'status': AttendanceStatus.completed.value,
          'checkOutAt': FieldValue.serverTimestamp(),
          'checkOutMethod': CheckOutMethod.exitQr.value,
          'checkOutBy': traineeId,
          'exitToken': submittedExitToken.trim(),
        });
      });

      final updated = await docRef.get();
      return _recordFromDoc(updated);
    } on AttendanceFailure {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw AttendanceFailure(
          AttendanceErrorCode.invalidExitToken,
          'Invalid exit QR code',
        );
      }
      if (e.code == 'unavailable') {
        throw AttendanceFailure(AttendanceErrorCode.offline, 'No internet');
      }
      throw UnknownFailure(e.message ?? e.code);
    }
  }

  @override
  Future<AttendanceRecord> endSession({
    required String attendanceId,
    required String trainerUid,
  }) async {
    try {
      final docRef = _firestore
          .collection(FirestoreCollections.attendance)
          .doc(attendanceId);

      await _firestore.runTransaction((tx) async {
        final snap = await tx.get(docRef);
        if (!snap.exists || snap.data() == null) {
          throw AttendanceFailure(
            AttendanceErrorCode.noActiveSession,
            'No active session',
          );
        }
        final current = _recordFromDoc(snap);
        if (current.status != AttendanceStatus.active) {
          throw AttendanceFailure(
            AttendanceErrorCode.alreadyCheckedOut,
            'Already checked out',
          );
        }
        tx.update(docRef, {
          'status': AttendanceStatus.completed.value,
          'checkOutAt': FieldValue.serverTimestamp(),
          'checkOutMethod': CheckOutMethod.trainer.value,
          'checkOutBy': trainerUid,
        });
      });

      final updated = await docRef.get();
      return _recordFromDoc(updated);
    } on AttendanceFailure {
      rethrow;
    } on FirebaseException catch (e) {
      if (e.code == 'unavailable') {
        throw AttendanceFailure(AttendanceErrorCode.offline, 'No internet');
      }
      throw UnknownFailure(e.message ?? e.code);
    }
  }

  @override
  Future<int> autoCloseExpiredSessions({
    required int maxSessionMinutes,
    required String actorUid,
  }) async {
    final activeSnap = await _firestore
        .collection(FirestoreCollections.attendance)
        .where('status', isEqualTo: AttendanceStatus.active.value)
        .get();

    final now = DateTime.now();
    var closed = 0;

    for (final doc in activeSnap.docs) {
      final record = _recordFromDoc(doc);
      if (record.isMissedCheckout(
        maxSessionMinutes: maxSessionMinutes,
        now: now,
      )) {
        final autoOut =
            record.checkInAt.add(Duration(minutes: maxSessionMinutes));
        await _firestore.runTransaction((tx) async {
          final fresh = await tx.get(doc.reference);
          if (!fresh.exists ||
              fresh.data()?['status'] != AttendanceStatus.active.value) {
            return;
          }
          tx.update(doc.reference, {
            'status': AttendanceStatus.completed.value,
            'checkOutAt': Timestamp.fromDate(autoOut),
            'checkOutMethod': CheckOutMethod.autoClosed.value,
            'checkOutBy': actorUid,
          });
          closed++;
        });
      }
    }
    return closed;
  }

  @override
  Future<String> rotateExitToken(String adminUid) async {
    final token = 'EXIT-${CodeGenerator.generateCheckInCode()}';
    await _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.exitSettingsDoc)
        .set({
      'token': token,
      'rotatedAt': FieldValue.serverTimestamp(),
      'rotatedBy': adminUid,
    });
    return token;
  }

  @override
  Future<void> updateMaxSessionMinutes(int minutes, String adminUid) async {
    await _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.gymSettingsDoc)
        .set(
      {
        'maxSessionMinutes': minutes,
        'updatedAt': FieldValue.serverTimestamp(),
        'updatedBy': adminUid,
      },
      SetOptions(merge: true),
    );
  }
}

class UnconfiguredAttendanceRepository implements AttendanceRepository {
  @override
  Stream<List<AttendanceRecord>> watchActive() => Stream.value(const []);

  @override
  Stream<List<AttendanceRecord>> watchToday() => Stream.value(const []);

  @override
  Stream<AttendanceRecord?> watchMySession(String traineeId) =>
      Stream.value(null);

  @override
  Stream<List<AttendanceRecord>> watchAttendanceByDate(String dateKey) =>
      Stream.value(const []);

  @override
  Stream<String> watchExitToken() => Stream.value('EXIT-GYM-01');

  @override
  Stream<int> watchMaxSessionMinutes() => Stream.value(180);

  @override
  Future<AttendanceRecord> checkIn({
    required String qrOrCode,
    required CheckInMethod method,
    required String trainerUid,
  }) async {
    throw AttendanceFailure(AttendanceErrorCode.offline, 'Not configured');
  }

  @override
  Future<AttendanceRecord> checkOutByExitQr({
    required String traineeId,
    required String submittedExitToken,
  }) async {
    throw AttendanceFailure(AttendanceErrorCode.offline, 'Not configured');
  }

  @override
  Future<AttendanceRecord> endSession({
    required String attendanceId,
    required String trainerUid,
  }) async {
    throw AttendanceFailure(AttendanceErrorCode.offline, 'Not configured');
  }

  @override
  Future<int> autoCloseExpiredSessions({
    required int maxSessionMinutes,
    required String actorUid,
  }) async =>
      0;

  @override
  Future<String> rotateExitToken(String adminUid) async => 'EXIT-GYM-01';

  @override
  Future<void> updateMaxSessionMinutes(int minutes, String adminUid) async {}
}

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredAttendanceRepository();
  }
  return FirebaseAttendanceRepository(FirebaseFirestore.instance);
});
