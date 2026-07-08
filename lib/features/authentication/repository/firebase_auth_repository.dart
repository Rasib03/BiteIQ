import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/exceptions/auth_exception.dart';
import '../../../data/models/user_profile_model.dart';
import 'auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    } catch (_) {
      throw const AuthException.unknown();
    }
  }

  @override
  Future<void> createUserWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user!;
      if (displayName != null && displayName.isNotEmpty) {
        await user.updateDisplayName(displayName);
      }
      await _ensureProfileExists(
        uid: user.uid,
        email: user.email ?? email,
        displayName: displayName ?? user.displayName ?? '',
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    } catch (_) {
      throw const AuthException.unknown();
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    } catch (_) {
      throw const AuthException.unknown();
    }
  }

  @override
  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthException(
          code: 'google-signin-cancelled',
          message: 'Google sign-in was cancelled.',
        );
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final result = await _firebaseAuth.signInWithCredential(credential);
      final user = result.user!;
      await _ensureProfileExists(
        uid: user.uid,
        email: user.email ?? '',
        displayName: user.displayName ?? googleUser.displayName ?? '',
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    } catch (_) {
      throw const AuthException.unknown();
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([_firebaseAuth.signOut(), _googleSignIn.signOut()]);
    } catch (_) {
      throw const AuthException.unknown();
    }
  }

  Future<void> _ensureProfileExists({
    required String uid,
    required String email,
    required String displayName,
  }) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) {
      final profile = UserProfileModel(
        uid: uid,
        displayName: displayName,
        email: email,
        dailyCalorieGoal: 2000,
        dailyWaterGoalL: 3.0,
        currentGoal: 'Maintain',
        createdAt: DateTime.now(),
      );
      await _db.collection('users').doc(uid).set(profile.toFirestore());
    }
  }

  AuthException _mapFirebaseException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const AuthException.userNotFound();
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-email':
        return const AuthException.invalidCredentials();
      case 'too-many-requests':
        return const AuthException.tooManyRequests();
      case 'network-request-failed':
        return const AuthException.networkError();
      default:
        return AuthException(
          code: e.code,
          message: e.message ?? 'An unexpected error occurred.',
        );
    }
  }
}
