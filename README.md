# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, ürünleri listeleyen, ürün detaylarını gösteren ve basit bir sepet simülasyonu içeren **Mini Katalog** mobil uygulaması.

Bu proje, Flutter haftalık eğitimi kapsamında; widget yapısı, sayfa geçişleri (Navigator), Route Arguments, temel UI tasarımı, JSON ile veri modeli oluşturma ve proje klasörleme mantığını uygulamalı olarak göstermek amacıyla hazırlanmıştır.

## Kullanılan Flutter Sürümü

| Araç    | Sürüm               |
|---------|---------------------|
| Flutter | 3.50.3 (stable)     |
| Dart    | 3.14.3              |

> Proje `Dart SDK >= 3.7.0` ile uyumludur; Flutter 3.29 ve üzeri sürümlerde de çalışır.

## Özellikler

- **Ana sayfa (Keşfet):** Başlık, arama kutusu, banner görseli, kategori filtreleri ve `GridView` ile ürün kartları
- **Arama ve filtreleme:** Ürün adına göre arama, kategoriye göre filtreleme
- **Ürün detayı:** Ürün görseli, açıklama, fiyat ve teknik özellikler
- **Sayfa geçişleri:** `Navigator.pushNamed` / `pop`, Named Routes ve **Route Arguments** ile ürün verisinin detay sayfasına taşınması
- **Sepet simülasyonu:** Sepete ekleme, adet arttırma/azaltma, toplam tutar, sipariş tamamlama (simülasyon) ve boş sepet ekranı
- **State güncelleme:** `setState` ve Flutter'ın kendi `ChangeNotifier` / `ListenableBuilder` yapısı ile (ekstra paket yok)
- **JSON simülasyonu:** [WANTAPI](https://wantapi.com/products.php) ürün verileri (20 ürün) `assets/data/products.json` dosyasında aynı yapıda tutulur, `fromJson` / `toJson` ile modele dönüştürülür
- **Görseller:** Ürün ve banner görselleri `Image.network` ile wantapi.com'dan yüklenir. İnternet yoksa banner için yerel `Image.asset` yedeği, ürünler için simge gösterilir

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet | Boş Sepet |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/01_ana_sayfa.png" width="180"> | <img src="screenshots/02_urun_detay.png" width="180"> | <img src="screenshots/03_sepet.png" width="180"> | <img src="screenshots/04_bos_sepet.png" width="180"> |

## Proje Klasör Yapısı

```
mini_katalog/
├── assets/
│   ├── data/
│   │   └── products.json        # Ürün verileri (JSON simülasyonu)
│   └── images/
│       └── banner.png           # İnternet yoksa kullanılan yedek banner
├── lib/
│   ├── main.dart                # Uygulama girişi, tema ve route tanımları
│   ├── core/
│   │   ├── app_routes.dart      # Named route isimleri
│   │   ├── app_theme.dart       # Uygulama teması ve renkler
│   │   └── formatters.dart      # Fiyat biçimlendirme ($)
│   ├── data/
│   │   └── product_repository.dart  # JSON okuma ve modele dönüştürme
│   ├── models/
│   │   └── product.dart         # Product ve ProductSpec modelleri (fromJson/toJson)
│   ├── state/
│   │   └── cart_controller.dart # Sepet durumu (ChangeNotifier)
│   ├── screens/
│   │   ├── home_screen.dart           # Ana sayfa / ürün listesi
│   │   ├── product_detail_screen.dart # Ürün detayı
│   │   └── cart_screen.dart           # Sepet
│   └── widgets/
│       ├── product_card.dart     # Grid ürün kartı
│       ├── product_image.dart    # Ağ/asset görseli + yükleme ve hata durumu
│       ├── cart_icon_button.dart # Rozetli sepet butonu
│       └── spec_chip.dart        # Özellik kutusu
├── screenshots/                 # README ekran görüntüleri
├── test/
│   └── widget_test.dart         # Model, sepet ve sayfa akışı testleri
└── pubspec.yaml
```

## Kurulum ve Çalıştırma

### Gereksinimler

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK ile birlikte gelir)
- Visual Studio Code (Flutter ve Dart eklentileri ile) veya Android Studio
- Android Emulator ya da fiziksel Android cihaz (iOS için macOS + Xcode)

### Adımlar

1. Depoyu klonlayın:
   ```bash
   git clone https://github.com/eylemkurt/mini_katalog.git
   cd mini_katalog
   ```
2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Kurulumu kontrol edin ve bir emülatör/cihaz bağlayın:
   ```bash
   flutter doctor
   flutter devices
   ```
4. Uygulamayı çalıştırın:
   ```bash
   flutter run
   ```

### Testleri Çalıştırma

```bash
flutter test
```

### APK Oluşturma (Opsiyonel)

```bash
flutter build apk --release
```
Oluşan dosya: `build/app/outputs/flutter-apk/app-release.apk`

## Kullanılan Paketler

Eğitim kapsamı gereği **ekstra paket kullanılmamıştır**. Yalnızca Flutter SDK içindeki `material.dart` kullanılmıştır.

## Veri Kaynakları Hakkında

Bu proje kapsamında kullanılan kaynaklar eğitim ve demo amaçlıdır, gerçek bir e-ticaret altyapısını temsil etmez:

- Banner görseli: https://wantapi.com/assets/banner.png
- Ürün verileri: https://wantapi.com/products.php

Ürün verileri, API yapısıyla aynı formatta (`id`, `name`, `tagline`, `description`, `price`, `currency`, `image`, `specs`) `assets/data/products.json` dosyasında tutulmaktadır. Ürün adları ve ticari markalar ilgili sahiplerinin mülkiyetindedir; bu proje Apple Inc. ile bağlantılı değildir.

> Görseller internetten yüklendiği için Android'de `INTERNET` izni `AndroidManifest.xml` dosyasına eklenmiştir.

## Geliştirici

**Eylem Kurt** · GitHub: [@eylemkurt](https://github.com/eylemkurt)
