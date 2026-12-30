import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../auth/data/models/app_user.dart';
import '../models/practice_plan.dart';

abstract class PracticeRepository {
  Stream<List<PracticePlan>> watchSentPractices(String trainerId);
  Stream<List<PracticePlan>> watchMyPractices(String traineeId);
  Stream<PracticePlan?> watchPractice(String practiceId);

  Future<void> sendPracticeToTrainees({
    required List<AppUser> trainees,
    required String trainerId,
    required String trainerName,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
  });

  Future<void> markPracticeDone({
    required String practiceId,
    required bool isDone,
  });
}

class FirebasePracticeRepository implements PracticeRepository {
  FirebasePracticeRepository(this._firestore);

  final FirebaseFirestore _firestore;

  PracticePlan _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = Map<String, dynamic>.from(doc.data()!);
    data['id'] = doc.id;
    for (final key in ['scheduledDate', 'doneAt', 'createdAt']) {
      final v = data[key];
      if (v is Timestamp) {
        data[key] = v.toDate().toIso8601String();
      }
    }
    return PracticePlan.fromJson(data);
  }

  @override
  Stream<List<PracticePlan>> watchSentPractices(String trainerId) {
    return _firestore
        .collection(FirestoreCollections.practices)
        .where('trainerId', isEqualTo: trainerId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort(
        (a, b) => (b.createdAt ?? b.scheduledDate)
            .compareTo(a.createdAt ?? a.scheduledDate),
      );
      return list;
    });
  }

  @override
  Stream<List<PracticePlan>> watchMyPractices(String traineeId) {
    return _firestore
        .collection(FirestoreCollections.practices)
        .where('traineeId', isEqualTo: traineeId)
        .snapshots()
        .map((snap) {
      final list = snap.docs.map(_fromDoc).toList();
      list.sort((a, b) => b.scheduledDate.compareTo(a.scheduledDate));
      return list;
    });
  }

  @override
  Stream<PracticePlan?> watchPractice(String practiceId) {
    return _firestore
        .collection(FirestoreCollections.practices)
        .doc(practiceId)
        .snapshots()
        .map((doc) => doc.exists && doc.data() != null ? _fromDoc(doc) : null);
  }

  @override
  Future<void> sendPracticeToTrainees({
    required List<AppUser> trainees,
    required String trainerId,
    required String trainerName,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
  }) async {
    for (final ex in exercises) {
      if (!isValidHttpsVideoUrl(ex.videoUrl)) {
        throw const AuthFailure('Invalid video URL: must use https://');
      }
    }

    final batch = _firestore.batch();
    final col = _firestore.collection(FirestoreCollections.practices);
    final exerciseMaps = exercises.map((e) => e.toJson()).toList();

    for (final trainee in trainees) {
      final docRef = col.doc();
      batch.set(docRef, {
        'id': docRef.id,
        'traineeId': trainee.uid,
        'traineeName': trainee.name,
        'trainerId': trainerId,
        'trainerName': trainerName,
        'title': title.trim(),
        'scheduledDate': Timestamp.fromDate(scheduledDate),
        'exercises': exerciseMaps,
        'isDone': false,
        'doneAt': null,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit();
  }

  @override
  Future<void> markPracticeDone({
    required String practiceId,
    required bool isDone,
  }) async {
    await _firestore
        .collection(FirestoreCollections.practices)
        .doc(practiceId)
        .update({
      'isDone': isDone,
      'doneAt': isDone ? FieldValue.serverTimestamp() : null,
    });
  }
}

class UnconfiguredPracticeRepository implements PracticeRepository {
  @override
  Stream<List<PracticePlan>> watchSentPractices(String trainerId) =>
      Stream.value(const []);

  @override
  Stream<List<PracticePlan>> watchMyPractices(String traineeId) =>
      Stream.value(const []);

  @override
  Stream<PracticePlan?> watchPractice(String practiceId) => Stream.value(null);

  @override
  Future<void> sendPracticeToTrainees({
    required List<AppUser> trainees,
    required String trainerId,
    required String trainerName,
    required String title,
    required DateTime scheduledDate,
    required List<PracticeExercise> exercises,
  }) async {}

  @override
  Future<void> markPracticeDone({
    required String practiceId,
    required bool isDone,
  }) async {}
}

final practiceRepositoryProvider = Provider<PracticeRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredPracticeRepository();
  }
  return FirebasePracticeRepository(FirebaseFirestore.instance);
});
