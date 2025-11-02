import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyB7x_nLJPo2Frrh3v5UeFpRl5vW7qcGaTQ",
            authDomain: "mealy-56763.firebaseapp.com",
            projectId: "mealy-56763",
            storageBucket: "mealy-56763.firebasestorage.app",
            messagingSenderId: "129511930007",
            appId: "1:129511930007:web:f9bc710a0e694bdb28d1d2",
            measurementId: "G-DH63JY3XFD"));
  } else {
    await Firebase.initializeApp();
  }
}
