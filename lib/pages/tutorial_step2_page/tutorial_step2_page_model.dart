import '/components/next_step_button_widget.dart';
import '/components/tutorial_success_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'tutorial_step2_page_widget.dart' show TutorialStep2PageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TutorialStep2PageModel extends FlutterFlowModel<TutorialStep2PageWidget> {
  ///  Local state fields for this page.

  bool? barTapped = false;

  ///  State fields for stateful widgets in this page.

  // Model for TutorialSuccess.
  late TutorialSuccessModel tutorialSuccessModel;
  // Model for NextStepButton.
  late NextStepButtonModel nextStepButtonModel;

  @override
  void initState(BuildContext context) {
    tutorialSuccessModel = createModel(context, () => TutorialSuccessModel());
    nextStepButtonModel = createModel(context, () => NextStepButtonModel());
  }

  @override
  void dispose() {
    tutorialSuccessModel.dispose();
    nextStepButtonModel.dispose();
  }
}
