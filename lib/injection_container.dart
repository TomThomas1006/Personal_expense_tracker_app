// lib/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Import FirebaseFirestore
// import 'package:google_sign_in/google_sign_in.dart'; // Removed GoogleSignIn import
import 'package:expense_tracker/features/transactions/data/datasources/transaction_local_data_source.dart';
import 'package:expense_tracker/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:expense_tracker/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/add_expense.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/add_income.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_expenses.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_incomes.dart';
import 'package:expense_tracker/features/transactions/domain/usecases/get_total_balance.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/add_transaction/add_transaction_bloc.dart';
import 'package:expense_tracker/core/theme/bloc/theme_bloc.dart';
import 'package:expense_tracker/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:expense_tracker/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:expense_tracker/features/auth/domain/repositories/auth_repository.dart';
import 'package:expense_tracker/features/auth/domain/usecases/get_auth_user.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_in_with_email_and_password.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_up_with_email_and_password.dart';
import 'package:expense_tracker/features/auth/domain/usecases/sign_out.dart';
import 'package:expense_tracker/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:expense_tracker/features/transactions/data/datasources/transaction_remote_data_source.dart'; // Import remote data source
import 'package:expense_tracker/features/transactions/domain/usecases/delete_transaction.dart'; // Import delete transaction use case
import 'package:expense_tracker/features/summary/presentation/bloc/summary_bloc.dart'; // Import SummaryBloc
import 'package:expense_tracker/features/transactions/domain/usecases/update_transaction.dart'; // Import UpdateTransaction use case

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton(() => Uuid());
  sl.registerLazySingleton(() => ThemeBloc());

  // Firebase
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance); // Register FirebaseFirestore
  // sl.registerLazySingleton<GoogleSignIn>(() { // Removed GoogleSignIn registration
  //   return GoogleSignIn.standard(); // Use the standard named constructor
  // });

  // Features - Auth
  // Bloc
  sl.registerFactory(() => AuthBloc(
        signUpWithEmailAndPassword: sl(),
        signInWithEmailAndPassword: sl(),
        signOut: sl(),
        getAuthUser: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => SignUpWithEmailAndPassword(sl()));
  sl.registerLazySingleton(() => SignInWithEmailAndPassword(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => GetAuthUser(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(firebaseAuth: sl()),
  );

  // Features - Transactions
  // Bloc
  sl.registerFactory(() => HomePageBloc(
    getExpenses: sl(),
    getIncomes: sl(),
    getTotalBalance: sl(),
    auth: sl(), // Add FirebaseAuth dependency
  ));
  sl.registerFactory(() => AddTransactionBloc(
    addExpense: sl(),
    addIncome: sl(),
    auth: sl(), // Add FirebaseAuth dependency
    updateTransaction: sl(), // Add UpdateTransaction dependency
  ));
  sl.registerFactory(() => SummaryBloc(
    getTotalBalance: sl(),
    getExpenses: sl(),
    getIncomes: sl(),
    auth: sl(), // Add FirebaseAuth dependency
  ));

  // Use cases
  sl.registerLazySingleton(() => AddExpense(sl(), sl())); // Add FirebaseAuth dependency
  sl.registerLazySingleton(() => AddIncome(sl(), sl())); // Add FirebaseAuth dependency
  sl.registerLazySingleton(() => GetExpenses(sl(), sl())); // Add FirebaseAuth dependency
  sl.registerLazySingleton(() => GetIncomes(sl(), sl())); // Add FirebaseAuth dependency
  sl.registerLazySingleton(() => GetTotalBalance(sl(), sl())); // Add FirebaseAuth dependency
  sl.registerLazySingleton(() => DeleteTransaction(sl(), sl())); // Register new DeleteTransaction use case
  sl.registerLazySingleton(() => UpdateTransaction(sl(), sl())); // Register new UpdateTransaction use case

  // Repository
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(localDataSource: sl(), remoteDataSource: sl(), auth: sl()),
  );

  // Data sources
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<TransactionRemoteDataSource>(
    () => TransactionRemoteDataSourceImpl(firestore: sl(), auth: sl(), uuid: sl()),
  );
}
