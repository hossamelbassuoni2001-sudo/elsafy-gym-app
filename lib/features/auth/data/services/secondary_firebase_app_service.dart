import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

/// Creates user accounts on a secondary [FirebaseApp] instance so the
/// currently signed-in Admin or Trainer is never signed out.
class SecondaryFirebaseAppService {
  static const String _secondaryAppName = 'elsafy_secondary_creator';

  Future<String> createAuthUser({
    required String email,
    required String temporaryPassword,
  }) async {
    FirebaseApp? secondaryApp;
    try {
      final defaultApp = Firebase.app();
      secondaryApp = await Firebase.initializeApp(
        name: _secondaryAppName,
        options: defaultApp.options,
      );
      final secondaryAuth = FirebaseAuth.instanceFor(app: secondaryApp);
      final credential = await secondaryAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: temporaryPassword,
      );
      final uid = credential.user?.uid;
      if (uid == null) {
        throw FirebaseAuthException(
          code: 'user-creation-failed',
          message: 'Created user returned null UID',
        );
      }
      await secondaryAuth.signOut();
      return uid;
    } finally {
      await secondaryApp?.delete();
    }
  }
}
