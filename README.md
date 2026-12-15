# Espresso Günlüğü

<img src="docs/gorseller/kapak.png" alt="Espresso Günlüğü. Koyu kahverengi zemin üzerinde latte art yapılmış bir fincan ve uygulamanın adı." width="100%">

Klasik kahve tariflerini adım adım gösteren, demlediğin her kahveyi puanlayıp not almanı sağlayan sade bir kahve uygulaması.

**Android, iOS ve masaüstü · Flutter · MVP aşamasında**

Demleme kayıtları şimdilik yalnızca uygulama açıkken tutuluyor; kalıcı kayıt sıradaki adım.

## Öne çıkan özellikler

| Bölüm | İçerik |
| --- | --- |
| **Kahve reçeteleri** | Espresso ve Cappuccino tarifleri; görsel, malzeme listesi ve numaralı hazırlanış adımlarıyla |
| **Demleme günlüğü** | Demlenen kahve, kullanılan çekirdek ya da bölge, 5 üzerinden puan ve tadım notları (sıcaklık, süre vb.) |
| **İki dil** | Türkçe ve İngilizce arayüz |
| **Kahve teması** | Espresso, karamel, krem ve kiremit tonlarından oluşan özel renk paleti |

## Yol haritası

- [ ] Demleme kayıtlarını cihazda kalıcı saklama
- [ ] Daha fazla demleme yöntemi: V60, Chemex, French press, Türk kahvesi
- [ ] Ekranlardaki tüm metinleri çeviri dosyalarına taşıma
- [ ] Ayarlar ekranı

<details>
<summary><b>Geliştirme</b></summary>

<br>

**Gereksinimler:** Flutter (Dart SDK `^3.11.1`)

```bash
git clone https://github.com/dnzrcpbykl/espresso_gunlugu.git
cd espresso_gunlugu
flutter pub get
flutter gen-l10n
flutter run
```

```
lib/
├── main.dart              Uygulama girişi, dil ve tema ayarları
├── theme/                 Renkler ve tema
├── models/                Tarif ve demleme kaydı modelleri
├── screens/               Tarifler, tarif detayı, günlük, yeni kayıt
└── l10n/                  app_tr.arb, app_en.arb
```

</details>

---

<sub>**English** · A small Flutter app with step-by-step coffee recipes and a personal brew log (coffee, bean, rating out of 5, tasting notes). Turkish and English UI. MVP: brew logs are kept in memory for now.</sub>

<sub>Geliştirici: [Namo Yazılım](https://github.com/dnzrcpbykl)</sub>
