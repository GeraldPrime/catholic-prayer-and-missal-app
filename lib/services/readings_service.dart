import 'dart:convert';
import 'package:flutter/services.dart';

class Reading {
  final String title;
  final String reference;
  final String text;

  Reading({required this.title, required this.reference, required this.text});

  factory Reading.fromJson(Map<String, dynamic> json) {
    return Reading(
      title: json['title'] ?? '',
      reference: json['reference'] ?? '',
      text: json['text'] ?? '',
    );
  }
}

class DailyReading {
  final String date;
  final String dayOfWeek;
  final String liturgicalDay;
  final String lectionaryNumber;
  final List<Reading> readings;

  DailyReading({
    required this.date,
    required this.dayOfWeek,
    required this.liturgicalDay,
    required this.lectionaryNumber,
    required this.readings,
  });

  factory DailyReading.fromJson(Map<String, dynamic> json) {
    return DailyReading(
      date: json['date'] ?? '',
      dayOfWeek: json['day_of_week'] ?? '',
      liturgicalDay: json['liturgical_day'] ?? '',
      lectionaryNumber: json['lectionary_number'] ?? '',
      readings:
          (json['readings'] as List<dynamic>?)
              ?.map((r) => Reading.fromJson(r as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Reading? getReading(String titlePattern) {
    for (var reading in readings) {
      if (reading.title.toLowerCase().contains(titlePattern.toLowerCase())) {
        return reading;
      }
    }
    return null;
  }

  Reading? get firstReading =>
      getReading('reading i') ?? getReading('reading 1');
  Reading? get secondReading =>
      getReading('reading ii') ?? getReading('reading 2');
  Reading? get responsorialPsalm => getReading('responsorial');
  Reading? get alleluia => getReading('alleluia');
  Reading? get gospel => getReading('gospel');
}

class ReadingsService {
  static Map<String, DailyReading>? _readingsCache;
  static List<String>? _failedDays;

  /// Clear the cache to force reloading readings
  static void clearCache() {
    _readingsCache = null;
    _failedDays = null;
  }

  static Future<void> loadReadings() async {
    if (_readingsCache != null) return;

    try {
      final String jsonString = await rootBundle.loadString(
        'assets/readings/usccb_readings_2026_full_year_with_feasts.json',
      );
      final Map<String, dynamic> data = json.decode(jsonString);

      _failedDays =
          (data['failed_days'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [];

      final List<dynamic> readingsList = data['readings'] ?? [];
      _readingsCache = {};

      for (var reading in readingsList) {
        final dailyReading = DailyReading.fromJson(
          reading as Map<String, dynamic>,
        );
        _readingsCache![dailyReading.date] = dailyReading;
      }
    } catch (e) {
      _readingsCache = {};
      _failedDays = [];
    }
  }

  static Future<DailyReading?> getReadingsForDate(DateTime date) async {
    await loadReadings();

    final dateString = _formatDate(date);
    return _readingsCache?[dateString];
  }

  static bool isFailedDay(DateTime date) {
    final dateString = _formatDate(date);
    return _failedDays?.contains(dateString) ?? false;
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
