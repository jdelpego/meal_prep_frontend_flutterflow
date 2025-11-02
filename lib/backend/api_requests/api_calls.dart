import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class OptimizeMealPrepCall {
  static Future<ApiCallResponse> call({
    List<String>? ingredientListList,
    int? kcalories = 700,
    int? carbsPercent = 40,
    int? proteinPercent = 30,
    int? fatPercent = 30,
  }) async {
    final ingredientList = _serializeList(ingredientListList);

    final ffApiRequestBody = '''
{
  "foods": ${ingredientList},
  "kcalories": ${kcalories},
  "carbs_percent": ${carbsPercent},
  "protein_percent": ${proteinPercent},
  "fat_percent": ${fatPercent}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'optimizeMealPrep',
      apiUrl:
          'https://rl79w04h4a.execute-api.us-east-1.amazonaws.com/Prod/optimize_meal',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic response(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
  static dynamic recipe(dynamic response) => getJsonField(
        response,
        r'''$.recipe''',
      );
  static dynamic nutritionTargets(dynamic response) => getJsonField(
        response,
        r'''$.nutrition_targets''',
      );
  static int? targetKcalories(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.nutrition_targets.kcalories''',
      ));
  static int? targetCarbsPercent(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.nutrition_targets.carbs_percent''',
      ));
  static int? targetProteinPercent(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.nutrition_targets.protein_percent''',
      ));
  static int? targetFatPercent(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.nutrition_targets.fat_percent''',
      ));
  static double? targetVegetableG(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vegetable_g_calorie_ratio''',
      ));
  static double? targetFiberG(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.fiber_g''',
      ));
  static double? targetMagnesiumMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.magnesium_mg''',
      ));
  static double? targetPotassiumMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.potassium_mg''',
      ));
  static double? targetZincMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.zinc_mg''',
      ));
  static double? targetSeleniumUg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.selenium_ug''',
      ));
  static double? targetVitaminDUg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vitamin_d_ug''',
      ));
  static double? targetVitaminK2Ug(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vitamin_k2_ug''',
      ));
  static double? targetFolateUg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.folate_ug''',
      ));
  static double? targetVitaminB12Ug(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vitamin_b12_ug''',
      ));
  static double? targetOmega3G(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.omega3_epa_dha_g''',
      ));
  static double? targetVitaminCMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vitamin_c_mg''',
      ));
  static double? targetVitamEMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.vitamin_e_mg''',
      ));
  static double? targetCholineMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_targets.choline_mg''',
      ));
  static dynamic nutritionResults(dynamic response) => getJsonField(
        response,
        r'''$.nutrition_results''',
      );
  static double? kcalories(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.kcalories''',
      ));
  static double? carbsG(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.carbs_g''',
      ));
  static double? proteinG(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.protein_g''',
      ));
  static double? fatG(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.fat_g''',
      ));
  static double? omega3G(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.omega3_epa_dha_g''',
      ));
  static double? vitaminDUg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vitamin_d_ug''',
      ));
  static double? magnesiumMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.magnesium_mg''',
      ));
  static double? potassiumMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.potassium_mg''',
      ));
  static double? fiberG(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.fiber_g''',
      ));
  static double? seleniumUg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.selenium_ug''',
      ));
  static double? zingMg(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.zinc_mg''',
      ));
  static double? folateUg(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.folate_ug''',
      ));
  static double? vitaminB12Ug(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vitamin_b12_ug''',
      ));
  static double? vitaminCMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vitamin_c_mg''',
      ));
  static double? vitaminK2Ug(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vitamin_k2_ug''',
      ));
  static double? vitaminEMg(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vitamin_e_mg''',
      ));
  static double? cholineMg(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.choline_mg''',
      ));
  static int? vegetableG(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.nutrition_results.vegetable_g''',
      ));
  static double? vegetablePercent(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vegetable_weight_percent''',
      ));
  static double? carbsPercent(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.carbs_percent''',
      ));
  static double? proteinPercent(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.protein_percent''',
      ));
  static double? fatPercent(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.fat_percent''',
      ));
  static double? vegetableCalorieRatio(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.nutrition_results.vegetable_calorie_ratio''',
      ));
  static dynamic scores(dynamic response) => getJsonField(
        response,
        r'''$.scores''',
      );
  static double? macro(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.scores.macro''',
      ));
  static double? micro(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.scores.micro''',
      ));
  static List<String>? suggestedIngredients(dynamic response) => (getJsonField(
        response,
        r'''$.suggested_ingredients''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
