import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<String> _ingredientList = [];
  List<String> get ingredientList => _ingredientList;
  set ingredientList(List<String> value) {
    _ingredientList = value;
  }

  void addToIngredientList(String value) {
    ingredientList.add(value);
  }

  void removeFromIngredientList(String value) {
    ingredientList.remove(value);
  }

  void removeAtIndexFromIngredientList(int index) {
    ingredientList.removeAt(index);
  }

  void updateIngredientListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    ingredientList[index] = updateFn(_ingredientList[index]);
  }

  void insertAtIndexInIngredientList(int index, String value) {
    ingredientList.insert(index, value);
  }

  int _kcalories = 0;
  int get kcalories => _kcalories;
  set kcalories(int value) {
    _kcalories = value;
  }

  int _carbsPercent = 0;
  int get carbsPercent => _carbsPercent;
  set carbsPercent(int value) {
    _carbsPercent = value;
  }

  int _proteinPercent = 0;
  int get proteinPercent => _proteinPercent;
  set proteinPercent(int value) {
    _proteinPercent = value;
  }

  int _fatPercent = 0;
  int get fatPercent => _fatPercent;
  set fatPercent(int value) {
    _fatPercent = value;
  }
}
