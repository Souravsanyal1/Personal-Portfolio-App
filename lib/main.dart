import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'View/home_page.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Firebase if not already initialized
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint('Firebase initialized.');
    } else {
      debugPrint('Firebase already initialized.');
    }

    // Sign in anonymously if there is no current user
    final auth = FirebaseAuth.instance;
    if (auth.currentUser == null) {
      try {
        await auth.signInAnonymously();
        debugPrint('Signed in anonymously (uid=${auth.currentUser?.uid}).');
      } on FirebaseAuthException catch (ae) {
        debugPrint('FirebaseAuthException during anonymous sign-in: ${ae.message}');
      } catch (e, st) {
        debugPrint('Unexpected error during anonymous sign-in: $e\n$st');
      }
    } else {
      debugPrint('User already signed in (uid=${auth.currentUser?.uid}).');
    }
  } on FirebaseException catch (fe) {
    // Firebase-specific errors during initializeApp
    debugPrint('FirebaseException while initializing Firebase: ${fe.message}\n$fe');
  } catch (e, st) {
    // Any other unexpected error
    debugPrint('Unexpected error while initializing Firebase: $e\n$st');
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _changeTheme(ThemeMode mode) => setState(() => _themeMode = mode);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(brightness: Brightness.light),
      darkTheme: ThemeData(brightness: Brightness.dark),
      home: HomePage(onThemeChanged: _changeTheme, themeMode: _themeMode),
    );
  }
}
