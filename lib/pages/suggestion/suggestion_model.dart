import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'suggestion_widget.dart' show SuggestionWidget;
import 'package:flutter/material.dart';

class SuggestionModel extends FlutterFlowModel<SuggestionWidget> {
  ///  Local state fields for this page.

  String? suggestedIngredient;

  String? suggestedIngredientImage;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (optimizeMealPrep)] action in suggestion widget.
  ApiCallResponse? apiResult7ck;
  // Stores action output result for [Firestore Query - Query a collection] action in suggestion widget.
  FoodRecord? apiResultta6;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
