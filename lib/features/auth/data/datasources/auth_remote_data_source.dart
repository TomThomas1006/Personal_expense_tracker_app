// lib/features/auth/data/datasources/auth_remote_data_source.dart
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart'; // Removed GoogleSignIn import

abstract class AuthRemoteDataSource {
  // Future<UserCredential> signInWithGoogle(); // Removed Google Sign-In method
  Future<UserCredential> signUpWithEmailAndPassword(String email, String password);
  Future<UserCredential> signInWithEmailAndPassword(String email, String password);
  Future<void> signOut();
  // Removed updateDisplayName and changeUserPassword
  Stream<User?> get user;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  // final GoogleSignIn googleSignIn; // Removed GoogleSignIn field

  AuthRemoteDataSourceImpl({required this.firebaseAuth}); // Removed googleSignIn from constructor

  // @override
  // Future<UserCredential> signInWithGoogle() async { // Removed Google Sign-In implementation
  //   final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
  //   final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
  //   final OAuthCredential credential = GoogleAuthProvider.credential(
  //     accessToken: googleAuth?.accessToken,
  //     idToken: googleAuth?.idToken,
  //   );
  //   return await firebaseAuth.signInWithCredential(credential);
  // }

  @override
  Future<UserCredential> signUpWithEmailAndPassword(String email, String password) async {
    return await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    return await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut(); // Removed googleSignIn.signOut()
  }

  @override
  Stream<User?> get user => firebaseAuth.authStateChanges();

  // Removed updateDisplayName and changeUserPassword
}




