import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'tutorial_search_input_widget.dart' show TutorialSearchInputWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TutorialSearchInputModel
    extends FlutterFlowModel<TutorialSearchInputWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for placeSearch widget.
  FocusNode? placeSearchFocusNode;
  TextEditingController? placeSearchTextController;
  String? Function(BuildContext, String?)? placeSearchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    placeSearchFocusNode?.dispose();
    placeSearchTextController?.dispose();
  }
}
