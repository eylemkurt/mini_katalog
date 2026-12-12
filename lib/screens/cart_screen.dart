import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../state/cart_controller.dart';
import '../widgets/product_image.dart';

/// Sepet sayfası (simülasyon). Ürün adetleri güncellenebilir.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cart});

  final CartController cart;

  Future<void> _checkout(BuildContext context) async {
    final total = formatPrice(cart.totalPrice);
    await showDialog<void>(
      context: context,
      builder:
          (context) => AlertDialog(
            icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
            title: const Text('Sipariş alındı'),
            content: Text(
              'Toplam $total tutarındaki siparişiniz oluşturuldu.\n'
              '(Bu bir simülasyondur, gerçek ödeme alınmaz.)',
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tamam'),
              ),
            ],
          ),
    );
    cart.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet'), titleSpacing: 0),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          return Column(
            children: [
              Expanded(child: cart.isEmpty ? const _EmptyCart() : _buildList()),
              _buildFooter(context),
            ],
          );
        },
      ),
    );
  }

  Widget _buildList() {
    final items = cart.items;
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = items[index];
        final product = item.product;
        return Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ProductImage(product.image, width: 72, height: 72),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    product.tagline,
                    style: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: AppTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(formatPrice(item.total, product.currency)),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Azalt',
              onPressed: () => cart.decrease(product),
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text(
              '${item.quantity}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            IconButton(
              tooltip: 'Arttır',
              onPressed: () => cart.add(product),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, size: 20, color: AppTheme.textMuted),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Bu sepet eğitim amaçlı bir simülasyondur.',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Toplam', style: TextStyle(fontSize: 16)),
                Text(
                  formatPrice(cart.totalPrice),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: cart.isEmpty ? null : () => _checkout(context),
              child: const Text('Siparişi Tamamla'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 72, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            'Sepetiniz boş',
            style: TextStyle(fontSize: 16, color: AppTheme.textMuted),
          ),
          SizedBox(height: 4),
          Text(
            'Alışverişe başlamak için ürün ekleyin',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
