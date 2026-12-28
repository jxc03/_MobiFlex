import 'package:firebase_auth/firebase_auth.dart';

/// Starts a guest session without requiring an email or password.
Future<void> signInAsGuest() async {
  await FirebaseAuth.instance.signInAnonymously();
}
