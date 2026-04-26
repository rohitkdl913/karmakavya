import 'package:flutter/material.dart';

class PanchangaData {
  final String nepaliDate;
  final String englishDate;
  final String day;
  final String season;
  final String rtu;
  final String tithi;
  final String nakshatra;
  final String sunrise;
  final String sunset;
  final String moon;

  const PanchangaData({
    required this.nepaliDate,
    required this.englishDate,
    required this.day,
    required this.season,
    required this.rtu,
    required this.tithi,
    required this.nakshatra,
    required this.sunrise,
    required this.sunset,
    required this.moon,
  });
}

class RashifalData {
  final String sign;
  final String signDevanagari;
  final String prediction;

  const RashifalData({
    required this.sign,
    required this.signDevanagari,
    required this.prediction,
  });
}

class FestivalData {
  final String date;
  final String name;
  final String type;

  const FestivalData({
    required this.date,
    required this.name,
    required this.type,
  });
}

class BhaktiItem {
  final IconData icon;
  final String label;

  const BhaktiItem({required this.icon, required this.label});
}

class QuickItem {
  final IconData icon;
  final String label;

  const QuickItem({required this.icon, required this.label});
}