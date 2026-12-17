import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'registration_page_widget.dart' show RegistrationPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RegistrationPageModel extends FlutterFlowModel<RegistrationPageWidget> {
  ///  Local state fields for this page.

  bool? submitting = false;

  bool? passwordsDiffer = false;

  bool? signupFailed = false;

  bool? profilePending = false;

  String? pendingName = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for learnerName widget.
  FocusNode? learnerNameFocusNode;
  TextEditingController? learnerNameTextController;
  String? Function(BuildContext, String?)? learnerNameTextControllerValidator;
  // State field(s) for registerEmail widget.
  FocusNode? registerEmailFocusNode;
  TextEditingController? registerEmailTextController;
  String? Function(BuildContext, String?)? registerEmailTextControllerValidator;
  String? _registerEmailTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'bygtihym' /* Enter your email address */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'tkr5fbu9' /* Enter a valid email address. */,
      );
    }
    return null;
  }

  // State field(s) for registerPassword widget.
  late FocusNode registerPasswordPasswordVisibilityFocusNode;
  FocusNode? registerPasswordFocusNode;
  TextEditingController? registerPasswordTextController;
  late bool registerPasswordVisibility;
  String? Function(BuildContext, String?)?
      registerPasswordTextControllerValidator;
  String? _registerPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '9mn7gviy' /* Enter your password */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'wch3i07r' /* Use at least 6 characters. */,
      );
    }

    return null;
  }

  // State field(s) for repeatPassword widget.
  late FocusNode repeatPasswordPasswordVisibilityFocusNode;
  FocusNode? repeatPasswordFocusNode;
  TextEditingController? repeatPasswordTextController;
  late bool repeatPasswordVisibility;
  String? Function(BuildContext, String?)?
      repeatPasswordTextControllerValidator;
  String? _repeatPasswordTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'tyzkohzs' /* Confirm your password. */,
      );
    }

    return null;
  }

  // Stores action output result for [Auth - Create Account] action in Button widget.
  String? signupError;

  @override
  void initState(BuildContext context) {
    registerEmailTextControllerValidator =
        _registerEmailTextControllerValidator;
    registerPasswordPasswordVisibilityFocusNode = FocusNode();
    registerPasswordVisibility = false;
    registerPasswordTextControllerValidator =
        _registerPasswordTextControllerValidator;
    repeatPasswordPasswordVisibilityFocusNode = FocusNode();
    repeatPasswordVisibility = false;
    repeatPasswordTextControllerValidator =
        _repeatPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    learnerNameFocusNode?.dispose();
    learnerNameTextController?.dispose();

    registerEmailFocusNode?.dispose();
    registerEmailTextController?.dispose();

    registerPasswordFocusNode?.dispose();
    registerPasswordTextController?.dispose();
    registerPasswordPasswordVisibilityFocusNode.dispose();
    repeatPasswordFocusNode?.dispose();
    repeatPasswordTextController?.dispose();
    repeatPasswordPasswordVisibilityFocusNode.dispose();
  }

  /// Action blocks.
  Future finishRegistration(BuildContext context) async {
    bool? savedProfile;

    savedProfile = await actions.saveLearnerProfile(
      pendingName,
    );
    if (savedProfile == true) {
      profilePending = false;
      updatePage(() {});
    } else {
      profilePending = true;
      updatePage(() {});
      submitting = false;
      updatePage(() {});
    }
  }
}
