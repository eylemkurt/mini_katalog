import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

/// Katalog verisi: banner görseli ve ürün listesi.
class CatalogData {
  const CatalogData({required this.banner, required this.products});

  final String banner;
  final List<Product> products;
}

/// Ürün verilerini okuyan katman.
///
/// Ürün verileri https://wantapi.com/products.php adresindeki yapı ile
/// aynı formatta `assets/data/products.json` dosyasında tutulur ve buradan
/// okunur (JSON simülasyonu). Ürün görselleri ise wantapi.com üzerinden
/// internetten yüklenir. İleride doğrudan API'ye geçmek için yalnızca bu
/// sınıfın değiştirilmesi yeterlidir.
class ProductRepository {
  ProductRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const String assetPath = 'assets/data/products.json';

  final AssetBundle _bundle;

  Future<CatalogData> loadCatalog() async {
    // Ağ isteği simülasyonu için kısa bir gecikme.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final raw = await _bundle.loadString(assetPath);
    return parseCatalog(raw);
  }

  /// Ham JSON metnini model nesnelerine dönüştürür.
  static CatalogData parseCatalog(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final products =
        (json['data'] as List<dynamic>)
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList();
    return CatalogData(banner: json['banner'] as String, products: products);
  }
}
