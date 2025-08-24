// lib/features/auth/domain/usecases/sign_up_with_email_and_password.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/auth/domain/repositories/auth_repository.dart';

class SignUpWithEmailAndPassword {
  final AuthRepository repository;

  SignUpWithEmailAndPassword(this.repository);

  Future<User?> call(String email, String password) async {
    return await repository.signUpWithEmailAndPassword(email, password);
  }
}






