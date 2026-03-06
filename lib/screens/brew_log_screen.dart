import 'package:flutter/material.dart';
import '../models/brew_log.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'add_brew_log_screen.dart';

class BrewLogScreen extends StatefulWidget {
  const BrewLogScreen({super.key});

  @override
  State<BrewLogScreen> createState() => _BrewLogScreenState();
}

class _BrewLogScreenState extends State<BrewLogScreen> {
  @override
  Widget build(BuildContext context) {
    final _ = AppLocalizations.of(context)!;

    return Scaffold(
      body: userBrewLogs.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ignore: deprecated_member_use
                  Icon(Icons.history, size: 64, color: AppTheme.espresso.withOpacity(0.3)),
                  const SizedBox(height: 16),
                  const Text("Henüz bir demleme kaydı yok.\nİlk kahveni kaydetmeye ne dersin?", 
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: userBrewLogs.length,
              itemBuilder: (context, index) {
                final log = userBrewLogs[index];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppTheme.caramel,
                      child: Icon(Icons.local_cafe, color: AppTheme.espresso),
                    ),
                    title: Text(log.coffeeName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${log.beanName} • ${log.date.day}/${log.date.month}/${log.date.year}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 20),
                        Text(log.rating.toString()),
                      ],
                    ),
                  ),
                );
              },
            ),
      // Yeni kayıt ekleme butonu
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.accentColor,
        onPressed: () async {
          // Sayfaya git ve dönmesini bekle
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddBrewLogScreen()),
          );
          // Geri döndüğünde listeyi yenile
          setState(() {});
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}