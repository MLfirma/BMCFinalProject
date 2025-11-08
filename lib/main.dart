import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:myapp/screens/auth_wrapper.dart';

Future<void> main() async {
  // 1. Ensure Flutter engine is initialized
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // 2. Preserve splash screen while Firebase initializes
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  try {
    // 3. Initialize Firebase safely (handles network delays in Firebase Studio)
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Optional: log Firebase init error
    debugPrint("Firebase initialization error: $e");
  }

  // 4. Run your main app
  runApp(const MyApp());

  // 5. Remove splash AFTER Flutter is ready and stable
  FlutterNativeSplash.remove();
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
        useMaterial3: true, // ✅ safer for Firebase Studio preview
      ),
      home: const AuthWrapper(), // 🟣 Start with your Login screen
    );
  }
}
