// 1. IMPORTING NECESSARY PACKAGES
// We need 'firebase_auth' to talk to the Firebase servers.
// We need 'foundation' to use 'debugPrint' which helps us see logs in the console.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

// 2. THE AUTH SERVICE CLASS
// Think of this class as a "Helper" or a "Bridge". 
// Its only job is to communicate between our UI (pages) and Firebase.
class FirebaseAuthService {
  
  // Create an instance (a copy) of the Firebase Authentication tool.
  // We use this 'instance' to call functions like 'createUser' or 'signIn'.
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 3. SIGN UP FUNCTION
  // 'Future<User?>' means this function takes time to finish.
  // It will eventually return a 'User' object if successful, or 'null' if it fails.
  Future<User?> signUpWithEmailAndPassword(String email, String password) async {
    try {
      // This line sends the email and password to Firebase to create a new account.
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // If everything worked, return the newly created user data.
      return credential.user;
      
    } on FirebaseAuthException catch (e) {
      // If Firebase sends an error, we catch it here.
      // We check the 'code' to see exactly what went wrong.
      if (e.code == 'email-already-in-use') {
        debugPrint('Error: This email is already being used by another account.');
      } else {
        debugPrint('Auth Error: ${e.code}');
      }
      // 'rethrow' sends the error back to the UI so we can show a SnackBar to the user.
      rethrow;
    } catch (e) {
      // This catches any other random errors that aren't related to Firebase.
      debugPrint('Unexpected Error: $e');
      rethrow;
    }
  }

  // 4. SIGN IN FUNCTION
  // Very similar to Sign Up, but it checks if the account already exists.
  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      // This line tells Firebase: "Here is an email and password, please log me in."
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
      
    } on FirebaseAuthException catch (e) {
      // Common errors for Sign In: 'user-not-found' or 'wrong-password'.
      if (e.code == 'user-not-found' || e.code == 'wrong-password' || e.code == 'invalid-credential') {
        debugPrint('Error: The email or password you entered is incorrect.');
      }
      rethrow;
    } catch (e) {
      debugPrint('Unexpected Error: $e');
      rethrow;
    }
  }

  // 5. SIGN OUT FUNCTION
  // This simple function tells Firebase to end the current user's session.
  Future<void> signOut() async {
    await _auth.signOut();
  }
}
