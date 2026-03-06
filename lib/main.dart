import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart'; // Senin belirlediğin import yapısı// Senin belirlediğin import yapısı
import 'theme/app_theme.dart';
import 'screens/home_screen.dart'; 

void main() {
  runApp(const EspressoApp());
}

class EspressoApp extends StatelessWidget {
  const EspressoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('tr', ''),
        Locale('en', ''),
      ],
      
      // Uygulama doğrudan alt menülü ana ekranla açılacak
      home: const HomeScreen(),
    );
  }
}