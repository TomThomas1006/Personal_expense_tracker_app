// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:expense_tracker/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  // @override
  // Future<User?> signInWithGoogle() async { // Removed Google Sign-In implementation
  //   try {
  //     final userCredential = await remoteDataSource.signInWithGoogle();
  //     return userCredential.user;
  //   } on FirebaseAuthException catch (e) {
  //     throw e.message ?? 'An unknown error occurred during Google Sign-In.';
  //   }
  // }

  @override
  Future<User?> signUpWithEmailAndPassword(String email, String password) async {
    try {
      final userCredential = await remoteDataSource.signUpWithEmailAndPassword(email, password);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'An unknown error occurred during email sign-up.';
    }
  }

  @override
  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final userCredential = await remoteDataSource.signInWithEmailAndPassword(email, password);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'An unknown error occurred during email sign-in.';
    }
  }

  @override
  Future<void> signOut() async {
    await remoteDataSource.signOut();
  }

  @override
  Stream<User?> get user => remoteDataSource.user;

  // Removed updateDisplayName and changeUserPassword
}




