import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/practice_notice_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'location_found_page_widget.dart' show LocationFoundPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LocationFoundPageModel extends FlutterFlowModel<LocationFoundPageWidget> {
  ///  Local state fields for this page.

  bool? navigationStarted = false;

  bool? leaving = false;

  ///  State fields for stateful widgets in this page.

  // Model for PracticeNotice.
  late PracticeNoticeModel practiceNoticeModel;

  @override
  void initState(BuildContext context) {
    practiceNoticeModel = createModel(context, () => PracticeNoticeModel());
  }

  @override
  void dispose() {
    practiceNoticeModel.dispose();
  }
}
