import 'package:flutter/material.dart';

import '../core/app_routes.dart';
import '../core/app_theme.dart';
import '../data/product_repository.dart';
import '../models/product.dart';
import '../state/cart_controller.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_card.dart';
import '../widgets/product_image.dart';

/// Ana sayfa: başlık, arama, banner, kategori filtresi ve ürün ızgarası.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.cart, this.repository});

  final CartController cart;
  final ProductRepository? repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _allCategories = 'Tümü';

  late final ProductRepository _repository;
  final TextEditingController _searchController = TextEditingController();

  CatalogData? _catalog;
  String? _error;
  String _query = '';
  String _selectedCategory = _allCategories;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? ProductRepository();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    try {
      final catalog = await _repository.loadCatalog();
      if (!mounted) return;
      setState(() => _catalog = catalog);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'Ürünler yüklenemedi: $e');
    }
  }

  List<String> get _categories {
    final categories = <String>{_allCategories};
    for (final product in _catalog?.products ?? <Product>[]) {
      categories.add(product.category);
    }
    return categories.toList();
  }

  /// Arama metnine ve seçili kategoriye göre filtrelenmiş ürünler.
  List<Product> get _filteredProducts {
    final query = _query.trim().toLowerCase();
    return (_catalog?.products ?? []).where((product) {
      final matchesCategory =
          _selectedCategory == _allCategories ||
          product.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.tagline.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openDetail(Product product) {
    Navigator.pushNamed(context, AppRoutes.productDetail, arguments: product);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildBody()));
  }

  Widget _buildBody() {
    if (_error != null) {
      return Center(child: Text(_error!));
    }
    if (_catalog == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final products = _filteredProducts;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildHeader()),
        SliverToBoxAdapter(child: _buildSearchField()),
        SliverToBoxAdapter(child: _buildBanner()),
        SliverToBoxAdapter(child: _buildCategoryChips()),
        if (products.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'Aramanıza uygun ürün bulunamadı.',
                style: TextStyle(color: AppTheme.textMuted),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverGrid.builder(
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  onTap: () => _openDetail(product),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keşfet',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Sana en uygun cihazı bul.',
                  style: TextStyle(color: AppTheme.textMuted),
                ),
              ],
            ),
          ),
          CartIconButton(cart: widget.cart),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _query = value),
        decoration: InputDecoration(
          hintText: 'Ürün ara',
          prefixIcon: const Icon(Icons.search),
          suffixIcon:
              _query.isEmpty
                  ? null
                  : IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
          filled: true,
          fillColor: AppTheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 3,
          child: ProductImage(
            _catalog!.banner,
            fallbackAsset: 'assets/images/banner.png',
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return ChoiceChip(
            label: Text(category),
            selected: category == _selectedCategory,
            onSelected: (_) => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }
}
