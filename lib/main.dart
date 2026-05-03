import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase init is optional at startup for local demo mode.
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Ignore if Firebase is not configured yet.
  }

  runApp(const MLinkApp());
}
