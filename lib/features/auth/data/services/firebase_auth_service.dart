import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class FirebaseAuthService {


  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signUpWithEmailAndPassword(
      String email, String password) async {
    try {

      UserCredential credential =
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return credential.user;

    } on FirebaseAuthException catch (e) {


      if (e.code == 'email-already-in-use') {
        debugPrint(
            'Error: This email is already being used by another account.');
      } else {

        debugPrint('Auth Error: ${e.code}');
      }

      rethrow;

    } catch (e) {


      debugPrint('Unexpected Error: $e');

      rethrow;
    }
  }
  Future<User?> signInWithEmailAndPassword(
      String email, String password) async {
    try {

      UserCredential credential =
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );


      return credential.user;

    } on FirebaseAuthException catch (e) {

      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {

        debugPrint(
            'Error: The email or password you entered is incorrect.');
      }

      rethrow;

    } catch (e) {

      debugPrint('Unexpected Error: $e');

      rethrow;
    }
  }

  Future<void> signOut() async {

    await _auth.signOut();
  }
}