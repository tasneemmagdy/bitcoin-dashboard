import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:time_series_dashboard/data/models/forecast_model.dart';
import 'package:time_series_dashboard/data/models/metrics_model.dart';
import 'package:time_series_dashboard/data/models/price_model.dart';

class LocalDataLoader {


  // PriceModel

  static Future<List<PriceModel>> loadPrice() async {
    final jsonString = await rootBundle.loadString('assets/data/bitcoin.json');
    final dynamic jsonData = json.decode(jsonString);

    List<dynamic> data;

    if (jsonData is Map<String, dynamic>) {
      final firstListEntry = jsonData.entries.firstWhere(
        (e) => e.value is List,
        orElse: () => throw Exception('No List found in bitcoin.json'),
      );
      data = firstListEntry.value as List<dynamic>;
    } else if (jsonData is List) {
      data = jsonData;
    } else {
      throw Exception('Unsupported JSON format for bitcoin.json');
    }

    return data.map((e) => PriceModel.fromJson(e)).toList();
  }

  // ForecastModel

  static Future<List<ForecastModel>> loadForecast() async {
    final jsonString = await rootBundle.loadString('assets/data/forecast.json');
    final dynamic jsonData = json.decode(jsonString);

    List<dynamic> data;

    if (jsonData is Map<String, dynamic>) {
      final firstListEntry = jsonData.entries.firstWhere(
        (e) => e.value is List,
        orElse: () => throw Exception('No List found in forecast.json'),
      );
      data = firstListEntry.value as List<dynamic>;
    } else if (jsonData is List) {
      data = jsonData;
    } else {
      throw Exception('Unsupported JSON format for forecast.json');
    }

    return data.map((e) => ForecastModel.fromJson(e)).toList();
  }

  // MetricsModel

  static Future<List<MetricsModel>> loadMetrics() async {
    final jsonString = await rootBundle.loadString('assets/data/metrics.json');
    final dynamic jsonData = json.decode(jsonString);

    List<dynamic> data;

    if (jsonData is Map<String, dynamic>) {
      final firstListEntry = jsonData.entries.firstWhere(
        (e) => e.value is List,
        orElse: () => throw Exception('No List found in metrics.json'),
      );
      data = firstListEntry.value as List<dynamic>;
    } else if (jsonData is List) {
      data = jsonData;
    } else {
      throw Exception('Unsupported JSON format for metrics.json');
    }

    return data.map((e) => MetricsModel.fromJson(e)).toList();
  }
}