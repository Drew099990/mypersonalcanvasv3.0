import 'package:flutter/material.dart';
import "package:firebase_core/firebase_core.dart";

import "firebase_options.dart";
import "screen/splash.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    runApp(const MyApp());
  } catch (error, stackTrace) {
    debugPrint("Firebase initialization failed: $error");
    debugPrintStack(stackTrace: stackTrace);
    runApp(StartupErrorApp(error: error.toString()));
  }
}

class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({super.key, required this.error});

  final String error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              "Unable to start the app because Firebase could not initialize.\n\n$error",
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My Personal Canvas",
      home: const SplashPage(),
    );
  }
}
