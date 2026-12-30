import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/code_generator.dart';
import '../../../auth/data/models/app_user.dart';
import '../../../auth/data/models/user_role.dart';
import '../../../auth/data/services/secondary_firebase_app_service.dart';

/// Admin repository for creating, listing, and deactivating trainer accounts.
abstract class TrainerManagementRepository {
  Stream<List<AppUser>> watchTrainers();

  Future<String> createTrainer({
    required String name,
    required String email,
    required String phone,
    required String createdByUid,
  });

  Future<void> setTrainerActive({
    required String uid,
    required bool active,
  });
}

class FirebaseTrainerManagementRepository
    implements TrainerManagementRepository {
  FirebaseTrainerManagementRepository({
    required FirebaseFirestore firestore,
    required SecondaryFirebaseAppService secondaryAuthService,
  }) : this._(firestore, secondaryAuthService);

  FirebaseTrainerManagementRepository._(
      this._firestore, this._secondaryAuthService);

  final FirebaseFirestore _firestore;
  final SecondaryFirebaseAppService _secondaryAuthService;

  @override
  Stream<List<AppUser>> watchTrainers() {
    return _firestore
        .collection(FirestoreCollections.users)
        .where('role', isEqualTo: UserRole.trainer.value)
        .snapshots()
        .map((snap) {
      return snap.docs.map((doc) {
        final data = Map<String, dynamic>.from(doc.data());
        data['uid'] = doc.id;
        return AppUser.fromJson(data);
      }).toList();
    });
  }

  @override
  Future<String> createTrainer({
    required String name,
    required String email,
    required String phone,
    required String createdByUid,
  }) async {
    try {
      final tempPassword = CodeGenerator.generateTemporaryPassword();
      final uid = await _secondaryAuthService.createAuthUser(
        email: email,
        temporaryPassword: tempPassword,
      );
      await _firestore.collection(FirestoreCollections.users).doc(uid).set({
        'uid': uid,
        'name': name.trim(),
        'email': email.trim(),
        'phone': phone.trim(),
        'role': UserRole.trainer.value,
        'active': true,
        'mustChangePassword': true,
        'createdBy': createdByUid,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return tempPassword;
    } on FirebaseAuthException catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    } catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  @override
  Future<void> setTrainerActive({
    required String uid,
    required bool active,
  }) async {
    await _firestore.collection(FirestoreCollections.users).doc(uid).update({
      'active': active,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}

class UnconfiguredTrainerManagementRepository
    implements TrainerManagementRepository {
  @override
  Stream<List<AppUser>> watchTrainers() => Stream.value(const []);

  @override
  Future<String> createTrainer({
    required String name,
    required String email,
    required String phone,
    required String createdByUid,
  }) async {
    throw const AuthFailure('Firebase is not configured yet.');
  }

  @override
  Future<void> setTrainerActive({
    required String uid,
    required bool active,
  }) async {}
}

final trainerManagementRepositoryProvider =
    Provider<TrainerManagementRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredTrainerManagementRepository();
  }
  return FirebaseTrainerManagementRepository(
    firestore: FirebaseFirestore.instance,
    secondaryAuthService: SecondaryFirebaseAppService(),
  );
});
