import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'repeat_step_button_model.dart';
export 'repeat_step_button_model.dart';

/// DSL component RepeatStepButton
class RepeatStepButtonWidget extends StatefulWidget {
  const RepeatStepButtonWidget({
    super.key,
    this.onRepeat,
  });

  final Future Function()? onRepeat;

  @override
  State<RepeatStepButtonWidget> createState() => _RepeatStepButtonWidgetState();
}

class _RepeatStepButtonWidgetState extends State<RepeatStepButtonWidget> {
  late RepeatStepButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RepeatStepButtonModel());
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
        onPressed: () async {
          await widget.onRepeat?.call();
        },
        text: FFLocalizations.of(context).getText(
          'um20hf9d' /* Repeat Step */,
        ),
        icon: Icon(
          Icons.replay_rounded,
          size: 15.0,
        ),
        options: FFButtonOptions(
          width: double.infinity,
          height:
              functions.readingControlHeight(FFAppState().readingSize, 64.0),
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
          color: FlutterFlowTheme.of(context).primaryBackground,
          textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.roboto(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).primary,
                fontSize: FFAppState().readingSize,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
              ),
          elevation: 0.0,
          borderSide: BorderSide(
            color: FlutterFlowTheme.of(context).primary,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
    );
  }
}
