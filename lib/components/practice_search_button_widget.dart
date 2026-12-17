import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'practice_search_button_model.dart';
export 'practice_search_button_model.dart';

/// DSL component PracticeSearchButton
class PracticeSearchButtonWidget extends StatefulWidget {
  const PracticeSearchButtonWidget({
    super.key,
    this.onSearch,
  });

  final Future Function()? onSearch;

  @override
  State<PracticeSearchButtonWidget> createState() =>
      _PracticeSearchButtonWidgetState();
}

class _PracticeSearchButtonWidgetState
    extends State<PracticeSearchButtonWidget> {
  late PracticeSearchButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PracticeSearchButtonModel());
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
          await widget.onSearch?.call();
        },
        text: FFLocalizations.of(context).getText(
          'ewmhei53' /* Search */,
        ),
        options: FFButtonOptions(
          width: double.infinity,
          height:
              functions.readingControlHeight(FFAppState().readingSize, 64.0),
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
          color: FlutterFlowTheme.of(context).primary,
          textStyle: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.roboto(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).info,
                fontSize: FFAppState().readingSize,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
              ),
          elevation: 0.0,
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
    );
  }
}
