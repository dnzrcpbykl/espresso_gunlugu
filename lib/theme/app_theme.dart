import 'package:flutter/material.dart';

class AppTheme {
  // --- Renk Paletimiz ---
  static const Color espresso = Color(0xFF3E2723); // Koyu kahverengi (Metinler ve Appbar)
  static const Color caramel = Color(0xFFD7CCC8);  // Sütlü kahve (Kart arka planları)
  static const Color cream = Color(0xFFFFF8E1);    // Kırık beyaz/Yulaf (Ana arka plan)
  static const Color accentColor = Color(0xFFD84315); // Kiremit rengi (Rozetler ve butonlar için vurgu)

  // --- Açık Tema Ayarları ---
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: cream, // Uygulamanın genel arka plan rengi
      primaryColor: espresso,
      
      // Üst menü (AppBar) tasarımı
      appBarTheme: const AppBarTheme(
        backgroundColor: espresso,
        foregroundColor: cream, // Başlık yazısı rengi
        elevation: 0, // Altındaki gölgeyi kaldırıp modern bir görünüm verir
        centerTitle: true,
      ),
      
      // Genel yazı tipleri ve boyutları
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: espresso, fontSize: 28, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: espresso, fontSize: 20, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: espresso, fontSize: 16),
        bodyMedium: TextStyle(color: espresso, fontSize: 14),
      ),

      // Buton tasarımı
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Köşeleri hafif yuvarlatılmış butonlar
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}