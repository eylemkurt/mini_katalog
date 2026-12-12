import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/core/formatters.dart';
import 'package:mini_katalog/data/product_repository.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart_controller.dart';

const sampleJson = {
  'id': 1,
  'name': 'Test Ürünü',
  'tagline': 'Kısa açıklama',
  'description': 'Uzun açıklama',
  'price': 99.5,
  'currency': 'USD',
  'category': 'HomePod',
  'image': 'https://wantapi.com/assets/images/homepod_mini.png',
  'specs': {'Pil': '10 saat'},
};

void main() {
  group('Product modeli', () {
    test('fromJson / toJson', () {
      final product = Product.fromJson(sampleJson);
      expect(product.name, 'Test Ürünü');
      expect(product.price, 99.5);
      expect(product.specs.single.value, '10 saat');
      expect(product.toJson(), sampleJson);
    });

    test('products.json dosyası doğru okunur', () {
      final raw = File('assets/data/products.json').readAsStringSync();
      final catalog = ProductRepository.parseCatalog(raw);
      expect(catalog.products, hasLength(20));
      expect(catalog.products.first.name, 'iPhone 15 Pro');
      for (final product in catalog.products) {
        expect(product.image, startsWith('https://wantapi.com/assets/'));
        expect(product.specs, isNotEmpty);
      }
    });
  });

  group('CartController', () {
    test('ekleme, azaltma ve toplam', () {
      final cart = CartController();
      final product = Product.fromJson(sampleJson);
      cart.add(product);
      cart.add(product);
      expect(cart.itemCount, 2);
      expect(cart.totalPrice, 199.0);
      cart.decrease(product);
      expect(cart.quantityOf(product), 1);
      cart.decrease(product);
      expect(cart.isEmpty, isTrue);
    });
  });

  test('formatPrice', () {
    expect(formatPrice(1599), r'$1.599');
    expect(formatPrice(99.5), r'$99,50');
    expect(formatPrice(3499, 'TRY'), '₺3.499');
  });

  testWidgets('Ana sayfa → detay → sepet akışı', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MiniKatalogApp(cart: CartController()));
    // Ürünler yüklenene kadar bekle (asset okuma gerçek asenkron işlemdir).
    for (var i = 0; i < 50 && find.text('Keşfet').evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.text('Keşfet'), findsOneWidget);
    expect(find.text('iPhone 15 Pro'), findsOneWidget);

    // Arama filtresi
    await tester.enterText(find.byType(TextField), 'watch');
    await tester.pumpAndSettle();
    expect(find.text('iPhone 15 Pro'), findsNothing);
    expect(find.text('Apple Watch Series 9'), findsOneWidget);

    // Detay sayfasına geçiş (Route Arguments)
    await tester.tap(find.text('Apple Watch Series 9'));
    await tester.pumpAndSettle();
    expect(find.text('Açıklama'), findsOneWidget);

    // Sepete ekle
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pumpAndSettle();
    expect(find.text('Sepete Ekle (sepette 1 adet)'), findsOneWidget);

    // Sepet sayfası
    await tester.tap(find.byTooltip('Sepet'));
    await tester.pumpAndSettle();
    expect(find.text('Sepet'), findsOneWidget);
    expect(find.text('Apple Watch Series 9'), findsOneWidget);
  });
}
