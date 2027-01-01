import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/errors/app_exception.dart';
import '../models/app_user.dart';

/// Abstract authentication & current-user profile repository.
abstract class AuthRepository {
  Stream<AppUser?> watchAuthUser();

  Future<AppUser> signInWithIdentifier({
    required String identifier,
    required String password,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> signOut();

  Future<int> getMaxSessionMinutes();

  Future<void> updateMaxSessionMinutes(int minutes);
}

/// Firebase Auth + Firestore implementation of [AuthRepository].
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({required this._auth, required this._firestore});

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  @override
  Stream<AppUser?> watchAuthUser() {
    return _auth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;
      return _fetchUserDoc(firebaseUser.uid);
    });
  }

  @override
  Future<AppUser> signInWithIdentifier({
    required String identifier,
    required String password,
  }) async {
    try {
      final email = await _resolveEmail(identifier.trim());
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = credential.user?.uid;
      if (uid == null) {
        throw const AuthFailure('User ID missing after sign-in');
      }
      final user = await _fetchUserDoc(uid);
      if (user == null) {
        await _auth.signOut();
        throw const AuthFailure('User profile not found in database');
      }
      if (!user.active) {
        await _auth.signOut();
        throw const AccountDisabledFailure();
      }
      return user;
    } catch (e, st) {
      debugPrint('signInWithIdentifier failed: $e\n$st');
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  Future<String> _resolveEmail(String identifier) async {
    if (identifier.contains('@')) return identifier;
    // Allow login by phone number by looking up the email in users collection.
    final snap = await _firestore
        .collection(FirestoreCollections.users)
        .where('phone', isEqualTo: identifier)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) {
      throw const AuthFailure(
        'No account found for this phone number',
        'user-not-found',
      );
    }
    final email = snap.docs.first.data()['email'] as String?;
    if (email == null || email.isEmpty) {
      throw const AuthFailure('Account email is missing', 'invalid-email');
    }
    return email;
  }

  Future<AppUser?> _fetchUserDoc(String uid) async {
    final doc = await _firestore
        .collection(FirestoreCollections.users)
        .doc(uid)
        .get();
    if (!doc.exists || doc.data() == null) return null;
    final data = Map<String, dynamic>.from(doc.data()!);
    data['uid'] = doc.id;
    final subEnd = data['subscriptionEndDate'];
    if (subEnd is Timestamp) {
      data['subscriptionEndDate'] = subEnd.toDate().toIso8601String();
    }
    return AppUser.fromJson(data);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = _auth.currentUser;
      final email = user?.email;
      if (user == null || email == null) {
        throw const AuthFailure('Not signed in');
      }
      final cred = EmailAuthProvider.credential(
        email: email,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(cred);
      await user.updatePassword(newPassword);
      await _firestore
          .collection(FirestoreCollections.users)
          .doc(user.uid)
          .update({'mustChangePassword': false});
    } catch (e) {
      throw FirebaseErrorMapper.mapAuth(e);
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  @override
  Future<int> getMaxSessionMinutes() async {
    final doc = await _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.gymSettingsDoc)
        .get();
    return (doc.data()?['maxSessionMinutes'] as num?)?.toInt() ?? 180;
  }

  @override
  Future<void> updateMaxSessionMinutes(int minutes) async {
    await _firestore
        .collection(FirestoreCollections.settings)
        .doc(FirestoreCollections.gymSettingsDoc)
        .set({
          'maxSessionMinutes': minutes,
          'updatedAt': FieldValue.serverTimestamp(),
          'updatedBy': _auth.currentUser?.uid,
        }, SetOptions(merge: true));
  }
}

/// Fallback repository used when Firebase is not yet configured on device.
class UnconfiguredAuthRepository implements AuthRepository {
  @override
  Stream<AppUser?> watchAuthUser() => Stream.value(null);

  @override
  Future<AppUser> signInWithIdentifier({
    required String identifier,
    required String password,
  }) async {
    throw const AuthFailure(
      'Firebase is not configured yet. Add google-services.json or firebase_options.dart.',
      'firebase-not-configured',
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    throw const AuthFailure('Firebase is not configured yet.');
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    throw const AuthFailure('Firebase is not configured yet.');
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<int> getMaxSessionMinutes() async => 180;

  @override
  Future<void> updateMaxSessionMinutes(int minutes) async {}
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (Firebase.apps.isEmpty) {
    return UnconfiguredAuthRepository();
  }
  return FirebaseAuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  );
});
