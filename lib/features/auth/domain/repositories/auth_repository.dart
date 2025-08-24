import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  // Future<User?> signInWithGoogle(); // Removed Google Sign-In method
  Future<User?> signUpWithEmailAndPassword(String email, String password);
  Future<User?> signInWithEmailAndPassword(String email, String password);
  Future<void> signOut();
  Stream<User?> get user;
}




