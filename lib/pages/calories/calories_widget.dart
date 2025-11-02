import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calories_model.dart';
export 'calories_model.dart';

class CaloriesWidget extends StatefulWidget {
  const CaloriesWidget({super.key});

  static String routeName = 'calories';
  static String routePath = '/calories';

  @override
  State<CaloriesWidget> createState() => _CaloriesWidgetState();
}

class _CaloriesWidgetState extends State<CaloriesWidget> {
  late CaloriesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CaloriesModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                alignment: AlignmentDirectional(0.0, -0.6),
                child: Text(
                  'CALORIES?',
                  style: FlutterFlowTheme.of(context).displayLarge.override(
                        font: GoogleFonts.nerkoOne(
                          fontWeight: FlutterFlowTheme.of(context)
                              .displayLarge
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayLarge
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontSize: 70.0,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .displayLarge
                            .fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).displayLarge.fontStyle,
                      ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.85),
                child: FFButtonWidget(
                  onPressed: () async {
                    FFAppState().kcalories = (_model.sliderValue!).round();

                    context.goNamed(MacrosWidget.routeName);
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
              Align(
                alignment: AlignmentDirectional(0.0, -0.05),
                child: Container(
                  width: 350.0,
                  child: Slider.adaptive(
                    activeColor: FlutterFlowTheme.of(context).primaryText,
                    inactiveColor: Color(0xFFC9D5B9),
                    min: 100.0,
                    max: 1000.0,
                    value: _model.sliderValue ??= 600.0,
                    divisions: 180,
                    onChanged: (newValue) {
                      newValue = double.parse(newValue.toStringAsFixed(2));
                      safeSetState(() => _model.sliderValue = newValue);
                    },
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, -0.17),
                child: Text(
                  valueOrDefault<String>(
                    _model.sliderValue?.toString(),
                    '600',
                  ),
                  style: FlutterFlowTheme.of(context).displayMedium.override(
                        font: GoogleFonts.nerkoOne(
                          fontWeight: FontWeight.bold,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontStyle,
                        ),
                        fontSize: 60.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                        fontStyle: FlutterFlowTheme.of(context)
                            .displayMedium
                            .fontStyle,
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
