import '/components/next_step_button_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'tutorial_step3_page_widget.dart' show TutorialStep3PageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TutorialStep3PageModel extends FlutterFlowModel<TutorialStep3PageWidget> {
  ///  Local state fields for this page.

  bool? isStepCompleted = false;

  bool? showHint = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for placeSearch widget.
  FocusNode? placeSearchFocusNode;
  TextEditingController? placeSearchTextController;
  String? Function(BuildContext, String?)? placeSearchTextControllerValidator;
  // Model for NextStepButton.
  late NextStepButtonModel nextStepButtonModel;

  @override
  void initState(BuildContext context) {
    nextStepButtonModel = createModel(context, () => NextStepButtonModel());
  }

  @override
  void dispose() {
    placeSearchFocusNode?.dispose();
    placeSearchTextController?.dispose();

    nextStepButtonModel.dispose();
  }
}
