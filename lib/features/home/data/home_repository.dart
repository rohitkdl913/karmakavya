import 'package:flutter/material.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class HomeRepository {
  static const panchanga = PanchangaData(
    nepaliDate: '२०८३ बैशाख १०',
    englishDate: 'April 23',
    day: 'बिहीवार',
    season: 'वसन्त',
    rtu: 'उत्तरायण',
    tithi: 'बैशाख शुक्ल पक्ष - सप्तमी',
    nakshatra: 'पुनर्वशु upto 21:17',
    sunrise: '5:33',
    sunset: '18:33',
    moon: '10:30 AM',
  );

  static const rashifal = RashifalData(
    sign: 'Libra',
    signDevanagari: 'तुला · ♎',
    prediction: 'आज का दिन शुभ रहेगा। कार्यक्षेत्र में सफलता के संकेत हैं। परिवार के साथ समय बिताएं।',
  );

  static const festivals = [
    FestivalData(date: 'Chaitra 15', name: 'Hanuman Jayanti', type: 'Puja, Vrat'),
    FestivalData(date: 'Vaishakh 3', name: 'Akshaya Tritiya', type: 'Auspicious'),
  ];

  static const bhaktiItems = [
    BhaktiItem(icon: Icons.calendar_today_outlined, label: 'Date Converter'),
    BhaktiItem(icon: Icons.shopping_basket_outlined, label: 'Puja Samagri'),
    BhaktiItem(icon: Icons.palette_outlined, label: 'Rangaballi'),
    BhaktiItem(icon: Icons.access_time_outlined, label: 'Muhurta'),
  ];

  static const quickItems = [
    QuickItem(icon: Icons.auto_graph_rounded, label: 'Karmakanda'),
    QuickItem(icon: Icons.menu_book_rounded, label: 'Purana'),
    QuickItem(icon: Icons.music_note_rounded, label: 'Stotram'),
    QuickItem(icon: Icons.spa_rounded, label: 'Namawali'),
    QuickItem(icon: Icons.lightbulb_rounded, label: 'Aarati'),
    QuickItem(icon: Icons.star_rounded, label: 'Graha Jap'),
    QuickItem(icon: Icons.book_rounded, label: 'Veda'),
    QuickItem(icon: Icons.local_florist_rounded, label: 'Antyakarma'),
  ];
}