import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart'; // Senin belirlediğin import yapısı
import '../theme/app_theme.dart';
import 'recipes_screen.dart';
import 'brew_log_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Seçili olan sekmenin sırasını tutar (0: Reçeteler, 1: Günlük)
  int _selectedIndex = 0;

  // Alt menüye tıklandıkça değişecek olan ekranlarımızın listesi
  final List<Widget> _pages = [
    const RecipesScreen(),
    const BrewLogScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Dil dosyamızı çekiyoruz
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
      ),
      // Gövde kısmı, seçili index'e göre _pages listesinden ekranı getiriyor
      body: _pages[_selectedIndex],
      
      // Alt Menümüz
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppTheme.cream,
        selectedItemColor: AppTheme.accentColor, // Seçili ikon kiremit rengi
        // ignore: deprecated_member_use
        unselectedItemColor: AppTheme.espresso.withOpacity(0.5), // Seçili olmayanlar soluk kahve
        currentIndex: _selectedIndex,
        onTap: (index) {
          // setState, ekrandaki bir verinin değiştiğini Flutter'a haber verir ve ekranı yeniler
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.coffee_maker),
            label: l10n.coffeeRecipes,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.menu_book),
            label: l10n.myBrewLog,
          ),
        ],
      ),
    );
  }
}