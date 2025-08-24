// lib/features/auth/domain/usecases/get_auth_user.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/auth/domain/repositories/auth_repository.dart';

class GetAuthUser {
  final AuthRepository repository;

  GetAuthUser(this.repository);

  Stream<User?> call() {
    return repository.user;
  }
}






