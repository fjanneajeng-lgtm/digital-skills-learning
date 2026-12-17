import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

double readingTypeSize(
  double? readingSize,
  String? style,
) {
  // Scale from the 18-point baseline once. Flutter handles device text scaling.
  final body = readingSize == 20 || readingSize == 24 ? readingSize! : 18.0;
  const sizes = <String, double>{
    'headlineMedium': 28,
    'headlineSmall': 24,
    'titleMedium': 22,
    'titleSmall': 20,
    'safetyHeading': 20,
  };
  return body * (sizes[style] ?? 18.0) / 18.0;
}
