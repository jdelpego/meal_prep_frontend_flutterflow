import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'suggestion_model.dart';
export 'suggestion_model.dart';

class SuggestionWidget extends StatefulWidget {
  const SuggestionWidget({super.key});

  static String routeName = 'suggestion';
  static String routePath = '/suggestion';

  @override
  State<SuggestionWidget> createState() => _SuggestionWidgetState();
}

class _SuggestionWidgetState extends State<SuggestionWidget> {
  late SuggestionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SuggestionModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.apiResult7ck = await OptimizeMealPrepCall.call(
        ingredientListList: FFAppState().ingredientList,
        carbsPercent: FFAppState().carbsPercent,
        kcalories: FFAppState().kcalories,
        proteinPercent: FFAppState().proteinPercent,
        fatPercent: FFAppState().fatPercent,
      );

      if ((_model.apiResult7ck?.succeeded ?? true)) {
        _model.apiResultta6 = await queryFoodRecordOnce(
          queryBuilder: (foodRecord) => foodRecord.where(
            'title',
            isEqualTo: (List<String> suggestedIngredients) {
              return suggestedIngredients[0];
            }((getJsonField(
              (_model.apiResult7ck?.jsonBody ?? ''),
              r'''$.suggested_ingredients''',
              true,
            ) as List?)!
                .map<String>((e) => e.toString())
                .toList()
                .cast<String>()),
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull);
        _model.suggestedIngredient = _model.apiResultta6?.title;
        _model.suggestedIngredientImage = _model.apiResultta6?.imgUrl;
        safeSetState(() {});
      } else {
        return;
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
        backgroundColor: FlutterFlowTheme.of(context).primary,
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, -0.8),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: AutoSizeText(
                    'LONGEVITY SUGGESTION',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: FlutterFlowTheme.of(context).displayMedium.override(
                          font: GoogleFonts.nerkoOne(
                            fontWeight: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontStyle,
                          ),
                          fontSize: 60.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontStyle,
                        ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.3),
                child: DragTarget<String>(
                  onAcceptWithDetails: (details) async {
                    FFAppState().addToIngredientList(details.data);
                    safeSetState(() {});

                    safeSetState(() {});
                  },
                  builder: (context, _, __) {
                    return Lottie.asset(
                      'assets/jsons/Fire_in_pan_(1).json',
                      width: 350.0,
                      height: 350.0,
                      fit: BoxFit.contain,
                      animate: true,
                    );
                  },
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, -0.55),
                child: Container(
                  height: 100.0,
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Draggable<String>(
                        data: _model.suggestedIngredient!,
                        feedback: Material(
                          type: MaterialType.transparency,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              '${_model.suggestedIngredientImage}',
                              width: 80.0,
                              height: 80.0,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            '${_model.suggestedIngredientImage}',
                            width: 80.0,
                            height: 80.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 32.0)),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.85),
                child: FFButtonWidget(
                  onPressed: () async {
                    context.pushNamed(EndWidget.routeName);
                  },
                  text: 'NEXT',
                  options: FFButtonOptions(
                    width: 300.0,
                    height: 60.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).secondary,
                    textStyle:
                        FlutterFlowTheme.of(context).displaySmall.override(
                              font: GoogleFonts.nerkoOne(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .displaySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .displaySmall
                                    .fontStyle,
                              ),
                              letterSpacing: 0.5,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontStyle,
                            ),
                    elevation: 0.0,
                    borderRadius: BorderRadius.circular(999.0),
                    hoverColor: Color(0xFFEDEAE2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
