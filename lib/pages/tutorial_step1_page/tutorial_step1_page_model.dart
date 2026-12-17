import '/components/next_step_button_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'tutorial_step1_page_widget.dart' show TutorialStep1PageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TutorialStep1PageModel extends FlutterFlowModel<TutorialStep1PageWidget> {
  ///  Local state fields for this page.

  bool? isStepCompleted = false;

  ///  State fields for stateful widgets in this page.

  // Model for NextStepButton.
  late NextStepButtonModel nextStepButtonModel;

  @override
  void initState(BuildContext context) {
    nextStepButtonModel = createModel(context, () => NextStepButtonModel());
  }

  @override
  void dispose() {
    nextStepButtonModel.dispose();
  }
}
