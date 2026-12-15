# ☕ Espresso Günlüğü

Kahve tariflerini adım adım gösteren ve demlediğin kahveleri puanlayıp not almanı sağlayan, Flutter ile yazılmış basit bir kahve uygulaması.

*A simple Flutter app for coffee recipes and a personal brew log. — English summary below.*

> **Durum:** MVP. Kayıtlar şimdilik yalnızca bellekte tutuluyor; uygulama kapanınca demleme günlüğü sıfırlanır.

## Özellikler

- **Kahve Reçeteleri** — Espresso ve Cappuccino gibi tarifler; görsel, malzeme listesi ve numaralı hazırlanış adımlarıyla.
- **Demleme Günlüğüm** — Demlediğin kahveyi, kullandığın çekirdeği/bölgeyi, 5 üzerinden puanını ve tadım notlarını (sıcaklık, süre vb.) kaydet.
- **İki dil** — Türkçe ve İngilizce arayüz (`flutter_localizations` + ARB dosyaları).
- Alt menüyle iki sekme arasında geçiş, özel kahve temalı renk paleti.

## Teknolojiler

- Flutter / Dart (SDK `^3.11.1`)
- Material 3, `flutter_localizations`, `intl`
- `flutter_launcher_icons` (uygulama ikonu)

## Kurulum

```bash
git clone https://github.com/dnzrcpbykl/espresso_gunlugu.git
cd espresso_gunlugu
flutter pub get
flutter gen-l10n      # çeviri dosyalarını üretir
flutter run
```

Android, iOS, web, Windows, macOS ve Linux hedefleri projede mevcut.

## Proje yapısı

```
lib/
├── main.dart                  # Uygulama girişi, dil ve tema ayarları
├── theme/app_theme.dart       # Renkler ve tema
├── models/
│   ├── coffee_recipe.dart     # Tarif modeli + örnek tarifler
│   └── brew_log.dart          # Demleme kaydı modeli
├── screens/
│   ├── home_screen.dart       # Alt menülü ana ekran
│   ├── recipes_screen.dart    # Tarif listesi
│   ├── recipe_detail_screen.dart
│   ├── brew_log_screen.dart   # Günlük listesi
│   └── add_brew_log_screen.dart
└── l10n/                      # app_tr.arb, app_en.arb ve üretilen dosyalar
```

## Yol haritası

- [ ] Demleme kayıtlarını cihazda kalıcı saklama
- [ ] Daha fazla tarif (V60, Chemex, French press…)
- [ ] Ekranlardaki sabit metinleri de çeviri dosyalarına taşıma
- [ ] Ayarlar ekranı

---

## English

**Espresso Günlüğü** ("Espresso Journal") is a small Flutter app with two tabs: step-by-step coffee recipes, and a brew log where you record the coffee, the bean/origin, a rating out of 5 and tasting notes. The UI is available in Turkish and English. It is an MVP: brew logs are kept in memory only for now.

Run it with `flutter pub get`, `flutter gen-l10n` and `flutter run`.

## Geliştirici

[Namo Yazılım](https://github.com/dnzrcpbykl) · recep.baykal@yahoo.com
