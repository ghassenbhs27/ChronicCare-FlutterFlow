import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "YOUR_FIREBASE_WEB_API_KEY",
            authDomain: "chroniccare123.firebaseapp.com",
            projectId: "chroniccare123",
            storageBucket: "chroniccare123.firebasestorage.app",
            messagingSenderId: "806407336001",
            appId: "1:806407336001:web:66ac3641dcef8bb58a96c0",
            measurementId: "G-HCVH95YTV5"));
  } else {
    await Firebase.initializeApp();
  }
}
