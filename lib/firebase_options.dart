// File: firebase_options.dart
// Generated manually based on your Firebase project details.

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    return android; // fallback
  }

  // ✅ Web Firebase Config (for Chrome)
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyD6jIZ_rki3VQ4GUUm7MmWSsgNg-s4Nc9I",
    authDomain: "flutter-f8e7e.firebaseapp.com",
    projectId: "flutter-f8e7e",
    storageBucket: "flutter-f8e7e.firebasestorage.app",
    messagingSenderId: "430732482197",
    appId: "1:430732482197:web:1234567890abcdef", // dummy but required
  );

  // ✅ Android Config (from your JSON)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyD6jIZ_rki3VQ4GUUm7MmWSsgNg-s4Nc9I",
    appId: "1:430732482197:android:572d89d680c178e924ed9c",
    messagingSenderId: "430732482197",
    projectId: "flutter-f8e7e",
    storageBucket: "flutter-f8e7e.firebasestorage.app",
  );
}
