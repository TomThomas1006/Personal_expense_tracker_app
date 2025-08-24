// lib/features/auth/domain/usecases/sign_in_with_email_and_password.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/auth/domain/repositories/auth_repository.dart';

class SignInWithEmailAndPassword {
  final AuthRepository repository;

  SignInWithEmailAndPassword(this.repository);

  Future<User?> call(String email, String password) async {
    return await repository.signInWithEmailAndPassword(email, password);
  }
}






