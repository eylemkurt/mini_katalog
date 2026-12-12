import 'package:flutter/material.dart';

import 'core/app_routes.dart';
import 'core/app_theme.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'state/cart_controller.dart';

void main() {
  runApp(MiniKatalogApp(cart: CartController()));
}

/// Uygulamanın kök widget'ı.
///
/// Tema, named route tanımları ve sepet durumu (state) burada bağlanır.
class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key, required this.cart});

  final CartController cart;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => HomeScreen(cart: cart),
        AppRoutes.cart: (_) => CartScreen(cart: cart),
      },
      // Route Arguments: detay sayfasına Product nesnesi argüman olarak taşınır.
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.productDetail) {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => ProductDetailScreen(product: product, cart: cart),
          );
        }
        return null;
      },
    );
  }
}
