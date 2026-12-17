import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBsRpuPGIIj5DJaLirTjrEE6ds6ithrEBM",
            authDomain: "digital-skills-learning-6ej1gv.firebaseapp.com",
            projectId: "digital-skills-learning-6ej1gv",
            storageBucket: "digital-skills-learning-6ej1gv.firebasestorage.app",
            messagingSenderId: "298015344151",
            appId: "1:298015344151:web:60bede8bc00cf8d64abe52"));
  } else {
    await Firebase.initializeApp();
  }
}
