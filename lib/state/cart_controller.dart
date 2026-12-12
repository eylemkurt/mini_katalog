import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki bir satır: ürün + adet.
class CartItem {
  CartItem({required this.product, this.quantity = 1});

  final Product product;
  int quantity;

  double get total => product.price * quantity;
}

/// Basit sepet durumu (simülasyon).
///
/// Ekstra paket kullanmadan, Flutter'ın kendi [ChangeNotifier] sınıfı ile
/// durum değişiklikleri dinleyen widget'lara bildirilir.
class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.total);

  int quantityOf(Product product) {
    for (final item in _items) {
      if (item.product == product) return item.quantity;
    }
    return 0;
  }

  void add(Product product) {
    for (final item in _items) {
      if (item.product == product) {
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    _items.add(CartItem(product: product));
    notifyListeners();
  }

  /// Ürünün adedini bir azaltır; adet sıfıra inerse sepetten çıkarır.
  void decrease(Product product) {
    final index = _items.indexWhere((item) => item.product == product);
    if (index == -1) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere((item) => item.product == product);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
