import 'package:flutter/material.dart';
import '../models/brew_log.dart';
import '../theme/app_theme.dart';

class AddBrewLogScreen extends StatefulWidget {
  const AddBrewLogScreen({super.key});

  @override
  State<AddBrewLogScreen> createState() => _AddBrewLogScreenState();
}

class _AddBrewLogScreenState extends State<AddBrewLogScreen> {
  // Form verilerini tutacak değişkenler
  final _coffeeController = TextEditingController();
  final _beanController = TextEditingController();
  final _noteController = TextEditingController();
  double _rating = 3.0; // Varsayılan puan

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Yeni Demleme Kaydı"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kahve Adı
            TextField(
              controller: _coffeeController,
              decoration: const InputDecoration(
                labelText: "Hangi Kahveyi Demledin?",
                hintText: "Örn: V60, Espresso, Latte",
                prefixIcon: Icon(Icons.coffee),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            
            // Çekirdek Türü
            TextField(
              controller: _beanController,
              decoration: const InputDecoration(
                labelText: "Çekirdek / Bölge",
                hintText: "Örn: Etiyopya Kochere, Kolombiya",
                prefixIcon: Icon(Icons.eco),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            
            // Puanlama (Yıldız/Slider)
            Text("Puanın: ${_rating.toStringAsFixed(1)} / 5.0", 
                 style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Slider(
              value: _rating,
              min: 1,
              max: 5,
              divisions: 8, // 0.5'lik adımlarla puanlama
              activeColor: AppTheme.accentColor,
              onChanged: (value) {
                setState(() => _rating = value);
              },
            ),
            const SizedBox(height: 16),
            
            // Notlar
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Notların (Tadım, Sıcaklık, Saniye vb.)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 32),
            
            // Kaydet Butonu
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.espresso,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // Veriler boş değilse listeye ekle
                  if (_coffeeController.text.isNotEmpty) {
                    setState(() {
                      userBrewLogs.add(BrewLog(
                        coffeeName: _coffeeController.text,
                        beanName: _beanController.text,
                        rating: _rating,
                        date: DateTime.now(),
                        note: _noteController.text,
                      ));
                    });
                    // Kayıttan sonra bir önceki ekrana dön
                    Navigator.pop(context);
                  }
                },
                child: const Text("KAYDET VE GÜNLÜĞE EKLE", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}