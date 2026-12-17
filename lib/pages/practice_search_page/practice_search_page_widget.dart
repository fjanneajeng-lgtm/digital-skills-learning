import '/components/practice_notice_widget.dart';
import '/components/practice_task_header_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'practice_search_page_model.dart';
export 'practice_search_page_model.dart';

/// DSL page PracticeSearchPage
class PracticeSearchPageWidget extends StatefulWidget {
  const PracticeSearchPageWidget({super.key});

  static String routeName = 'PracticeSearchPage';
  static String routePath = '/practice-search';

  @override
  State<PracticeSearchPageWidget> createState() =>
      _PracticeSearchPageWidgetState();
}

class _PracticeSearchPageWidgetState extends State<PracticeSearchPageWidget> {
  late PracticeSearchPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PracticeSearchPageModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    _model.practiceInputTextController ??= TextEditingController();
    _model.practiceInputFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  wrapWithModel(
                    model: _model.practiceTaskHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PracticeTaskHeaderWidget(),
                  ),
                  Stack(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    children: [
                      AspectRatio(
                        aspectRatio: 1.45,
                        child: Semantics(
                          label: FFLocalizations.of(context).getVariableText(
                            enText: 'Google Maps view of the UNIMAS campus',
                            msText: 'Paparan kampus UNIMAS di Google Maps',
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16.0),
                            child: Image.asset(
                              'assets/images/practice_campus_map.png',
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 12.0, 8.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            borderRadius: BorderRadius.circular(32.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).primary,
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 2.0, 2.0, 2.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Icon(
                                  Icons.search_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 24.0,
                                ),
                                Expanded(
                                  child: Semantics(
                                    label: FFLocalizations.of(context)
                                        .getVariableText(
                                      enText: 'Search for a place',
                                      msText: 'Cari tempat',
                                    ),
                                    child: TextFormField(
                                      controller:
                                          _model.practiceInputTextController,
                                      focusNode: _model.practiceInputFocusNode,
                                      onChanged: (_) => EasyDebounce.debounce(
                                        '_model.practiceInputTextController',
                                        Duration(milliseconds: 0),
                                        () async {
                                          _model.noMatch = false;
                                          safeSetState(() {});
                                        },
                                      ),
                                      onFieldSubmitted: (_) async {
                                        if (!_model.openingResults!) {
                                          if (functions.isPracticeSearch(_model
                                              .practiceInputTextController
                                              .text)) {
                                            _model.openingResults = true;
                                            safeSetState(() {});
                                            _model.noMatch = false;
                                            safeSetState(() {});
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();

                                            context.pushNamed(
                                              PracticeResultsPageWidget
                                                  .routeName,
                                              queryParameters: {
                                                'searchText': serializeParam(
                                                  _model
                                                      .practiceInputTextController
                                                      .text,
                                                  ParamType.String,
                                                ),
                                              }.withoutNulls,
                                            );

                                            _model.openingResults = false;
                                            safeSetState(() {});
                                          } else {
                                            _model.noMatch = true;
                                            safeSetState(() {});
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();

                                            _model.updatePage(() {});
                                          }
                                        }
                                      },
                                      textInputAction: TextInputAction.search,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          'v8h09z5h' /* Search for a place */,
                                        ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.roboto(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize:
                                                  FFAppState().readingSize,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        errorBorder: InputBorder.none,
                                        focusedErrorBorder: InputBorder.none,
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 14.0, 0.0, 14.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.roboto(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: FFAppState().readingSize,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                      maxLines: 2,
                                      minLines: 1,
                                      keyboardType:
                                          (FFKeyboardType.text).flutterValue,
                                      cursorColor:
                                          FlutterFlowTheme.of(context).primary,
                                      validator: _model
                                          .practiceInputTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                                MergeSemantics(
                                    child: Semantics(
                                  label: FFLocalizations.of(context)
                                      .getVariableText(
                                    enText: 'Clear search',
                                    msText: 'Padam carian',
                                  ),
                                  child: FlutterFlowIconButton(
                                    buttonSize: 48.0,
                                    icon: Icon(
                                      Icons.cancel_outlined,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 26.0,
                                    ),
                                    onPressed: () async {
                                      safeSetState(() {
                                        _model.practiceInputTextController
                                            ?.clear();
                                      });
                                      _model.noMatch = false;
                                      safeSetState(() {});
                                    },
                                  ),
                                )),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (valueOrDefault<bool>(
                    _model.noMatch,
                    false,
                  ))
                    wrapWithModel(
                      model: _model.practiceNoticeModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: PracticeNoticeWidget(
                        icon: Icon(
                          Icons.error_outline_rounded,
                          color: FlutterFlowTheme.of(context).error,
                          size: 28.0,
                        ),
                        isError: true,
                        message: FFLocalizations.of(context).getVariableText(
                          enText: 'No matching places found. Please try again.',
                          msText: 'Tiada tempat yang sepadan. Sila cuba lagi.',
                        ),
                      ),
                    ),
                  FFButtonWidget(
                    onPressed: _model.openingResults!
                        ? null
                        : () async {
                            if (!_model.openingResults!) {
                              if (functions.isPracticeSearch(
                                  _model.practiceInputTextController.text)) {
                                _model.openingResults = true;
                                safeSetState(() {});
                                _model.noMatch = false;
                                safeSetState(() {});
                                FocusManager.instance.primaryFocus?.unfocus();

                                context.pushNamed(
                                  PracticeResultsPageWidget.routeName,
                                  queryParameters: {
                                    'searchText': serializeParam(
                                      _model.practiceInputTextController.text,
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );

                                _model.openingResults = false;
                                safeSetState(() {});
                              } else {
                                _model.noMatch = true;
                                safeSetState(() {});
                                FocusManager.instance.primaryFocus?.unfocus();

                                _model.updatePage(() {});
                              }
                            }
                          },
                    text: FFLocalizations.of(context).getText(
                      'jiwpkjn9' /* Search */,
                    ),
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: functions.readingControlHeight(
                          FFAppState().readingSize, 64.0),
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).labelMedium.override(
                                font: GoogleFonts.roboto(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).info,
                                fontSize: FFAppState().readingSize,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.practiceNoticeModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: PracticeNoticeWidget(
                      icon: Icon(
                        Icons.verified_user_rounded,
                        color: FlutterFlowTheme.of(context).success,
                        size: 28.0,
                      ),
                      isError: false,
                      message: FFLocalizations.of(context).getVariableText(
                        enText:
                            'Safe practice — nothing changes on your phone.',
                        msText:
                            'Latihan selamat — tiada perubahan pada telefon anda.',
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
