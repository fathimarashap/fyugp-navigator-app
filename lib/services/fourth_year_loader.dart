import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/fourth_year_models.dart';

class FourthYearLoader {
  static FourthYearData? _cachedData;

  static Future<FourthYearData> loadData() async {
    if (_cachedData != null) {
      return _cachedData!;
    }

    final String jsonString = await rootBundle.loadString('assets/data/fourth_year.json');
    final Map<String, dynamic> jsonData = json.decode(jsonString);

    _cachedData = FourthYearData.fromJson(jsonData);
    return _cachedData!;
  }
}