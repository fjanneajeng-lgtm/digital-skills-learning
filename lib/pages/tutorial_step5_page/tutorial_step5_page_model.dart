import '/components/finish_tutorial_button_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'tutorial_step5_page_widget.dart' show TutorialStep5PageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TutorialStep5PageModel extends FlutterFlowModel<TutorialStep5PageWidget> {
  ///  Local state fields for this page.

  bool? isStepCompleted = false;

  ///  State fields for stateful widgets in this page.

  // Model for FinishTutorialButton.
  late FinishTutorialButtonModel finishTutorialButtonModel;

  @override
  void initState(BuildContext context) {
    finishTutorialButtonModel =
        createModel(context, () => FinishTutorialButtonModel());
  }

  @override
  void dispose() {
    finishTutorialButtonModel.dispose();
  }
}
