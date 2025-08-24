import 'package:flutter/material.dart';
import 'package:expense_tracker/app.dart';
import 'package:expense_tracker/injection_container.dart' as di;
import 'package:firebase_core/firebase_core.dart'; // Import Firebase Core
import 'package:expense_tracker/firebase_options.dart'; // Import Firebase Options

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await di.init();
  runApp(const MyApp());
}



