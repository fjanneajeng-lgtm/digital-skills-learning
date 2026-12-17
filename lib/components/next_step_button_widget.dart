import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'next_step_button_model.dart';
export 'next_step_button_model.dart';

/// DSL component NextStepButton
class NextStepButtonWidget extends StatefulWidget {
  const NextStepButtonWidget({
    super.key,
    this.completed,
    this.onNext,
  });

  final bool? completed;
  final Future Function()? onNext;

  @override
  State<NextStepButtonWidget> createState() => _NextStepButtonWidgetState();
}

class _NextStepButtonWidgetState extends State<NextStepButtonWidget> {
  late NextStepButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NextStepButtonModel());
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
                  await widget.onNext?.call();
                }
              },
        text: FFLocalizations.of(context).getText(
          'wp9uky01' /* Next */,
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
