import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,);
  runApp(const MyApp()); // Use `const` for better performance
}

class MyApp extends StatelessWidget {
  // Add a `key` parameter to the constructor
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuve Control App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(), // Use `const` if `LoginScreen` is a const constructor
    );
  }
}