import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCivBrDnhPrxDHzA44JvEDUi0nCNUzlPZo",
            authDomain: "campus-eats-v8g0u4.firebaseapp.com",
            projectId: "campus-eats-v8g0u4",
            storageBucket: "campus-eats-v8g0u4.firebasestorage.app",
            messagingSenderId: "542487432215",
            appId: "1:542487432215:web:4552d429fbe3fcc0d96052"));
  } else {
    await Firebase.initializeApp();
  }
}
