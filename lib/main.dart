// lib/main.dart
import 'package:flutter/material.dart';

// 1. Import Firebase core package
import 'package:firebase_core/firebase_core.dart';

// 2. Import your generated Firebase options
import 'firebase_options.dart';

void main() async {
  // 3. Make sure Flutter bindings are initialized before Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // 4. Initialize Firebase with the correct platform options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 5. Run your app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My E-Commerce App'),
        ),
        body: const Center(
          child: Text('Firebase is Connected!'),
        ),
      ),
    );
  }
}f