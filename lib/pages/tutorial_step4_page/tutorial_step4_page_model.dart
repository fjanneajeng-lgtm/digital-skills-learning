import '/components/next_step_button_widget.dart';
import '/components/stadium_result_widget.dart';
import '/components/tutorial_place_result_widget.dart';
import '/components/tutorial_success_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'tutorial_step4_page_widget.dart' show TutorialStep4PageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TutorialStep4PageModel extends FlutterFlowModel<TutorialStep4PageWidget> {
  ///  Local state fields for this page.

  bool? isStepCompleted = false;

  bool? triedStadium = false;

  ///  State fields for stateful widgets in this page.

  // Model for mainCampus.
  late TutorialPlaceResultModel mainCampusModel;
  // Model for TutorialSuccess.
  late TutorialSuccessModel tutorialSuccessModel;
  // Model for stadium.
  late StadiumResultModel stadiumModel;
  // Model for NextStepButton.
  late NextStepButtonModel nextStepButtonModel;

  @override
  void initState(BuildContext context) {
    mainCampusModel = createModel(context, () => TutorialPlaceResultModel());
    tutorialSuccessModel = createModel(context, () => TutorialSuccessModel());
    stadiumModel = createModel(context, () => StadiumResultModel());
    nextStepButtonModel = createModel(context, () => NextStepButtonModel());
  }

  @override
  void dispose() {
    mainCampusModel.dispose();
    tutorialSuccessModel.dispose();
    stadiumModel.dispose();
    nextStepButtonModel.dispose();
  }
}
