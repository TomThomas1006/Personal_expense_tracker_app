// lib/features/auth/presentation/bloc/auth_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:expense_tracker/features/auth/domain/usecases/get_auth_user.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_in_with_email_and_password.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_up_with_email_and_password.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_out.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_event.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_state.dart';
// Removed imports for UpdateDisplayName and ChangeUserPassword

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignUpWithEmailAndPassword signUpWithEmailAndPassword;
  final SignInWithEmailAndPassword signInWithEmailAndPassword;
  final SignOut signOut;
  final GetAuthUser getAuthUser;
  // Removed updateDisplayName and changeUserPassword

  AuthBloc({
    required this.signUpWithEmailAndPassword,
    required this.signInWithEmailAndPassword,
    required this.signOut,
    required this.getAuthUser,
    // Removed updateDisplayName and changeUserPassword from constructor
  }) : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<SignUpWithEmailAndPasswordEvent>(_onSignUpWithEmailAndPasswordEvent);
    on<SignInWithEmailAndPasswordEvent>(_onSignInWithEmailAndPasswordEvent);
    on<SignOutEvent>(_onSignOutEvent);
    // Removed on<UpdateDisplayNameEvent> and on<ChangePasswordEvent>
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    // Check if a user is already signed in immediately
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      emit(Authenticated(user: user));
    } else {
      emit(Unauthenticated());
    }
    
    // Listen for subsequent auth state changes
    await emit.forEach<User?>(getAuthUser(), onData: (user) {
      if (user != null) {
        return Authenticated(user: user);
      } else {
        return Unauthenticated();
      }
    }, onError: (error, stackTrace) {
      return AuthError(message: error.toString());
    });
  }

  Future<void> _onSignUpWithEmailAndPasswordEvent(SignUpWithEmailAndPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await signUpWithEmailAndPassword(event.email, event.password);
      // State will be updated by the _onAppStarted stream listener
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'weak-password':
          errorMessage = 'The password provided is too weak.';
          break;
        case 'email-already-in-use':
          errorMessage = 'The account already exists for that email.';
          break;
        case 'invalid-email':
          errorMessage = 'The email address is not valid.';
          break;
        default:
          errorMessage = e.message ?? 'An unknown error occurred during sign up.';
      }
      emit(AuthError(message: errorMessage));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignInWithEmailAndPasswordEvent(SignInWithEmailAndPasswordEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await signInWithEmailAndPassword(event.email, event.password);
      // State will be updated by the _onAppStarted stream listener
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'No user found for that email.';
          break;
        case 'wrong-password':
          errorMessage = 'Wrong password provided for that user.';
          break;
        case 'invalid-email':
          errorMessage = 'The email address is not valid.';
          break;
        default:
          errorMessage = e.message ?? 'An unknown error occurred during login.';
      }
      emit(AuthError(message: errorMessage));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignOutEvent(SignOutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await signOut();
      // State will be updated by the _onAppStarted stream listener
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  // Removed _onUpdateDisplayNameEvent and _onChangePasswordEvent
}




