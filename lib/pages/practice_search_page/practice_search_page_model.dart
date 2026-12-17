import '/components/practice_notice_widget.dart';
import '/components/practice_task_header_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'practice_search_page_widget.dart' show PracticeSearchPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PracticeSearchPageModel
    extends FlutterFlowModel<PracticeSearchPageWidget> {
  ///  Local state fields for this page.

  bool? noMatch = false;

  bool? openingResults = false;

  ///  State fields for stateful widgets in this page.

  // Model for PracticeTaskHeader.
  late PracticeTaskHeaderModel practiceTaskHeaderModel;
  // State field(s) for practiceInput widget.
  FocusNode? practiceInputFocusNode;
  TextEditingController? practiceInputTextController;
  String? Function(BuildContext, String?)? practiceInputTextControllerValidator;
  // Model for PracticeNotice.
  late PracticeNoticeModel practiceNoticeModel1;
  // Model for PracticeNotice.
  late PracticeNoticeModel practiceNoticeModel2;

  @override
  void initState(BuildContext context) {
    practiceTaskHeaderModel =
        createModel(context, () => PracticeTaskHeaderModel());
    practiceNoticeModel1 = createModel(context, () => PracticeNoticeModel());
    practiceNoticeModel2 = createModel(context, () => PracticeNoticeModel());
  }

  @override
  void dispose() {
    practiceTaskHeaderModel.dispose();
    practiceInputFocusNode?.dispose();
    practiceInputTextController?.dispose();

    practiceNoticeModel1.dispose();
    practiceNoticeModel2.dispose();
  }
}
