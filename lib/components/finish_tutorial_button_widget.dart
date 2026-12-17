import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'finish_tutorial_button_model.dart';
export 'finish_tutorial_button_model.dart';

/// DSL component FinishTutorialButton
class FinishTutorialButtonWidget extends StatefulWidget {
  const FinishTutorialButtonWidget({
    super.key,
    this.completed,
  });

  final bool? completed;

  @override
  State<FinishTutorialButtonWidget> createState() =>
      _FinishTutorialButtonWidgetState();
}

class _FinishTutorialButtonWidgetState
    extends State<FinishTutorialButtonWidget> {
  late FinishTutorialButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FinishTutorialButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: FFButtonWidget(
        onPressed: !widget!.completed!
            ? null
            : () async {
                if (widget!.completed!) {
                  if (loggedIn) {
                    await currentUserReference!.update(createUsersRecordData(
                      tutorialCompleted: true,
                    ));
                  } else {
                    FFAppState().mapsTutorialCompleted = true;
                    FFAppState().update(() {});
                  }

                  context.pushNamed(PracticeIntroPageWidget.routeName);
                }
              },
        text: FFLocalizations.of(context).getText(
          'w3zetui8' /* Finish Tutorial */,
        ),
        options: FFButtonOptions(
          width: double.infinity,
          height:
              functions.readingControlHeight(FFAppState().readingSize, 64.0),
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: widget!.completed!
              ? FlutterFlowTheme.of(context).primary
              : FlutterFlowTheme.of(context).alternate,
          textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.roboto(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: widget!.completed!
                    ? FlutterFlowTheme.of(context).info
                    : FlutterFlowTheme.of(context).secondaryText,
                fontSize: FFAppState().readingSize,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
              ),
          elevation: 0.0,
          borderRadius: BorderRadius.circular(20.0),
          disabledColor: FlutterFlowTheme.of(context).alternate,
          disabledTextColor: FlutterFlowTheme.of(context).secondaryText,
        ),
      ),
    );
  }
}
