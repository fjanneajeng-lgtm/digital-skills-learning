import '/components/practice_location_card_widget.dart';
import '/components/practice_task_header_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'practice_results_page_widget.dart' show PracticeResultsPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PracticeResultsPageModel
    extends FlutterFlowModel<PracticeResultsPageWidget> {
  ///  Local state fields for this page.

  String? selectedPlace = '';

  bool? openingLocation = false;

  ///  State fields for stateful widgets in this page.

  // Model for PracticeTaskHeader.
  late PracticeTaskHeaderModel practiceTaskHeaderModel;
  // Model for practiceMainCampus.
  late PracticeLocationCardModel practiceMainCampusModel;
  // Model for practiceStadium.
  late PracticeLocationCardModel practiceStadiumModel;

  @override
  void initState(BuildContext context) {
    practiceTaskHeaderModel =
        createModel(context, () => PracticeTaskHeaderModel());
    practiceMainCampusModel =
        createModel(context, () => PracticeLocationCardModel());
    practiceStadiumModel =
        createModel(context, () => PracticeLocationCardModel());
  }

  @override
  void dispose() {
    practiceTaskHeaderModel.dispose();
    practiceMainCampusModel.dispose();
    practiceStadiumModel.dispose();
  }
}
