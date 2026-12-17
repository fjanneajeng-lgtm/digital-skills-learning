// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:cloud_firestore/cloud_firestore.dart' as db;

Future<bool> saveLearnerProfile(String? learnerName) async {
  final user = auth.FirebaseAuth.instance.currentUser;
  if (user == null || user.isAnonymous) return false;
  final name = (learnerName ?? '').trim();
  final created = user.metadata.creationTime;
  try {
    // FlutterFlow may already have created this document. Keep its other fields.
    await db.FirebaseFirestore.instance.collection('users').doc(user.uid).set(
      <String, dynamic>{
        'uid': user.uid,
        'email': user.email ?? '',
        'tutorial_started': false,
        'tutorial_completed': false,
        'practice_completed': false,
        if (name.isNotEmpty) 'display_name': name,
        'created_time': created == null
            ? db.FieldValue.serverTimestamp()
            : db.Timestamp.fromDate(created),
      },
      db.SetOptions(merge: true),
    ).timeout(const Duration(seconds: 15));
    return true;
  } catch (_) {
    // A retry writes the same UID and never creates another account.
    return false;
  }
}
