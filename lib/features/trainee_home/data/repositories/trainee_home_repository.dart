import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../attendance/data/models/attendance_record.dart';

/// Repository for trainee home data (recent attendance history).
abstract class TraineeHomeRepository {
  Stream<List<AttendanceRecord>> watchMyAttendance(String traineeId);
}

class FirebaseTraineeHomeRepository implements TraineeHomeRepository {
  FirebaseTraineeHomeRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Stream<List<AttendanceRecord>> watchMyAttendance(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.attendance)
        .where('traineeId', isEqualTo: traineeId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['id'] = doc.id;
        for (final key in ['checkInAt', 'checkOutAt']) {
          final v = data[key];
          if (v is Timestamp) {
            data[key] = v.toDate().toIso8601String();
          }
        }
        return AttendanceRecord.fromJson(data);
      }).toList();
      list.sort((a, b) => b.checkInAt.compareTo(a.checkInAt));
      return list;
    });
  }
}

class UnconfiguredTraineeHomeRepository implements TraineeHomeRepository {
  @override
  Stream<List<AttendanceRecord>> watchMyAttendance(String traineeId) =>
      Stream.value(const []);
}

final traineeHomeRepositoryProvider = Provider<TraineeHomeRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredTraineeHomeRepository();
  }
  return FirebaseTraineeHomeRepository(FirebaseFirestore.instance);
});
