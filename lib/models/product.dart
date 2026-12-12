/// Ürünün teknik özelliklerinden biri (örn. "Pil: 30 saat").
class ProductSpec {
  const ProductSpec({required this.label, required this.value});

  final String label;
  final String value;

  factory ProductSpec.fromJson(Map<String, dynamic> json) {
    return ProductSpec(
      label: json['label'] as String,
      value: json['value'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'label': label, 'value': value};
}

/// Katalogdaki bir ürünü temsil eden model sınıfı.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    this.currency = 'USD',
    required this.category,
    required this.image,
    this.specs = const [],
  });

  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String currency;
  final String category;
  final String image;
  final List<ProductSpec> specs;

  /// JSON (Map) verisinden Product nesnesi oluşturur.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      category: json['category'] as String? ?? 'Diğer',
      image: json['image'] as String,
      // API'de özellikler {"Çip": "A17 Pro", ...} şeklinde bir Map'tir.
      specs:
          (json['specs'] as Map<String, dynamic>? ?? {}).entries
              .map((e) => ProductSpec(label: e.key, value: '${e.value}'))
              .toList(),
    );
  }

  /// Product nesnesini tekrar JSON (Map) yapısına çevirir.
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'description': description,
    'price': price,
    'currency': currency,
    'category': category,
    'image': image,
    'specs': {for (final spec in specs) spec.label: spec.value},
  };

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
