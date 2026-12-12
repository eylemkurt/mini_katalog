import 'package:flutter/material.dart';

import '../core/app_routes.dart';
import '../state/cart_controller.dart';

/// Sepetteki ürün sayısını rozet (badge) olarak gösteren sepet butonu.
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key, required this.cart});

  final CartController cart;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Sepet',
          onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          icon: Badge(
            isLabelVisible: cart.itemCount > 0,
            label: Text('${cart.itemCount}'),
            child: const Icon(Icons.shopping_bag_outlined, size: 28),
          ),
        );
      },
    );
  }
}
