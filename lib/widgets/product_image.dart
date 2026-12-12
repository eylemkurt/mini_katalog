import 'package:flutter/material.dart';

/// Ürün görselini gösterir.
///
/// Adres `http` ile başlıyorsa görsel internetten (`Image.network`),
/// değilse uygulama içinden (`Image.asset`) yüklenir. Görsel yüklenemezse
/// (örneğin internet yoksa) yerine bir simge gösterilir.
class ProductImage extends StatelessWidget {
  const ProductImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackAsset,
  });

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;

  /// Ağ görseli yüklenemezse gösterilecek yerel görsel (opsiyonel).
  final String? fallbackAsset;

  @override
  Widget build(BuildContext context) {
    if (!path.startsWith('http')) {
      return Image.asset(path, width: width, height: height, fit: fit);
    }
    return Image.network(
      path,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return _placeholder(
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        if (fallbackAsset != null) {
          return Image.asset(
            fallbackAsset!,
            width: width,
            height: height,
            fit: fit,
          );
        }
        return _placeholder(
          const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
        );
      },
    );
  }

  Widget _placeholder(Widget child) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFF3F4F6),
      alignment: Alignment.center,
      child: child,
    );
  }
}
