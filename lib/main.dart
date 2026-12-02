import 'package:flutter/material.dart';

void main() {
  runApp(const MaisonChocolatApp());
}

// ============================================================================
// PALETA DE CORES & TEMA ESCURO DE LUXO
// ============================================================================
class AppColors {
  static const Color backgroundDark = Color(0xFF140B07); // Fundo marrom escuro luxuoso
  static const Color surfaceDark = Color(0xFF1F120A);     // Superfície dos cards
  static const Color surfaceElevated = Color(0xFF2A1910); // Elementos destacados
  static const Color goldLux = Color(0xFFD4AF37);       // Dourado metálico
  static const Color goldLight = Color(0xFFF3E5AB);     // Champanhe suave
  static const Color truffleRed = Color(0xFF8B1E24);    // Vermelho Lindt/Kopenhagen
  static const Color textLight = Color(0xFFFAF6F0);
  static const Color textMuted = Color(0xFFB0A49E);
}

class MaisonChocolatApp extends StatelessWidget {
  const MaisonChocolatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maison du Chocolat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.backgroundDark,
          primary: AppColors.goldLux,
          secondary: AppColors.goldLight,
          surface: AppColors.surfaceDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          foregroundColor: AppColors.goldLux,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// ============================================================================
// MODELOS DE DADOS COM URL DE IMAGENS REAIS
// ============================================================================
class ChocolateProduct {
  final String id;
  final String name;
  final String collection;
  final String category;
  final String description;
  final double price;
  final int cocoaPercentage;
  final String weight;
  final String imageUrl;
  final bool isBestSeller;

  const ChocolateProduct({
    required this.id,
    required this.name,
    required this.collection,
    required this.category,
    required this.description,
    required this.price,
    required this.cocoaPercentage,
    required this.weight,
    required this.imageUrl,
    this.isBestSeller = false,
  });
}

class CartItem {
  final ChocolateProduct product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;
}

// ============================================================================
// CATÁLOGO MOCKADO COM LINKS DE IMAGENS DIRETAS
// ============================================================================
// ============================================================================
// CATÁLOGO COM 8 IMAGENS REAIS VERIFICADAS E ATIVAS
// ============================================================================
// ============================================================================
// CATÁLOGO ATUALIZADO (Apenas chocolates sem o símbolo '%' no nome)
// ============================================================================
final List<ChocolateProduct> kCatalog = [
  const ChocolateProduct(
    id: '1',
    name: 'Língua de Gato Clássica',
    collection: 'Heritage Line',
    category: 'Clássicos',
    description:
        'O ícone absoluto da chocolateria fina. Chocolate ao leite cremoso que derrete instantaneamente na boca com textura aveludada.',
    price: 49.90,
    cocoaPercentage: 38,
    weight: '150g',
    imageUrl: 'https://images.unsplash.com/photo-1614088685112-0a760b71a3c8?auto=format&fit=crop&w=800&q=80',
    isBestSeller: true,
  ),
  const ChocolateProduct(
    id: '2',
    name: 'Trufas Lindor Rouge',
    collection: 'Swiss Reserve',
    category: 'Trufas',
    description:
        'Casca delicada de chocolate suíço recheada com ganache irresistivelmente cremosa que se funde ao primeiro toque.',
    price: 68.50,
    cocoaPercentage: 45,
    weight: '200g',
    imageUrl: 'https://images.unsplash.com/photo-1548907040-4baa42d10919?auto=format&fit=crop&w=800&q=80',
    isBestSeller: true,
  ),
  const ChocolateProduct(
    id: '4',
    name: 'Nhá Benta Tradicional',
    collection: 'Douceur',
    category: 'Clássicos',
    description:
        'Marshmallow aerado de baunilha sobre base de wafer crocante, totalmente coberto por chocolate ao leite nobre.',
    price: 42.00,
    cocoaPercentage: 36,
    weight: '180g',
    imageUrl: 'https://images.unsplash.com/photo-1606312619070-d48b4c652a52?auto=format&fit=crop&w=800&q=80',
    isBestSeller: true,
  ),
  const ChocolateProduct(
    id: '5',
    name: 'Coffret Degustação Ouro',
    collection: 'Royal Gift',
    category: 'Presentes',
    description:
        'Caixa presenteável com laço em cetim dourado contendo 24 bombons sortidos: pistache, avelã piemontesa, caramelo salgado e rum.',
    price: 149.90,
    cocoaPercentage: 55,
    weight: '320g',
    imageUrl: 'https://images.unsplash.com/photo-1549007994-cb92caebd54b?auto=format&fit=crop&w=800&q=80',
    isBestSeller: true,
  ),
  const ChocolateProduct(
    id: '6',
    name: 'Trufa Maracujá & Champagne',
    collection: 'Édition Limitée',
    category: 'Trufas',
    description:
        'O equilíbrio perfeito entre a acidez tropical do maracujá fresco e a elegância do espumante brut em chocolate branco.',
    price: 58.00,
    cocoaPercentage: 32,
    weight: '160g',
    imageUrl: 'https://images.unsplash.com/photo-1582176604856-e824b4736522?auto=format&fit=crop&w=800&q=80',
  ),
  const ChocolateProduct(
    id: '8',
    name: 'Cesta Grand Gourmand',
    collection: 'Royal Gift',
    category: 'Presentes',
    description:
        'Seleção completa para ocasiões inesquecíveis: tabletes Grand Cru, trufas sortidas, drágeas de amêndoas e creme de avelã.',
    price: 289.00,
    cocoaPercentage: 50,
    weight: '850g',
    imageUrl: 'https://images.unsplash.com/photo-1623660053975-cf75a8be0908?auto=format&fit=crop&w=800&q=80',
  ),
];


// ============================================================================
// TELA PRINCIPAL DE NAVEGAÇÃO
// ============================================================================
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<CartItem> _cart = [];
  final Set<String> _favorites = {'1', '5'};

  int get _totalCartItems =>
      _cart.fold(0, (sum, item) => sum + item.quantity);

  double get _cartSubtotal =>
      _cart.fold(0.0, (sum, item) => sum + item.totalPrice);

  void _addToCart(ChocolateProduct product, {int qty = 1}) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        _cart[index].quantity += qty;
      } else {
        _cart.add(CartItem(product: product, quantity: qty));
      }
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.surfaceElevated,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.goldLux, width: 0.5),
        ),
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: AppColors.goldLux),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${product.name} adicionado à sacola',
                style: const TextStyle(color: AppColors.textLight),
              ),
            ),
          ],
        ),
        action: SnackBarAction(
          label: 'VER SACOLA',
          textColor: AppColors.goldLux,
          onPressed: () => setState(() => _currentIndex = 2),
        ),
      ),
    );
  }

  void _updateQuantity(String productId, int delta) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == productId);
      if (index >= 0) {
        _cart[index].quantity += delta;
        if (_cart[index].quantity <= 0) {
          _cart.removeAt(index);
        }
      }
    });
  }

  void _clearCart() {
    setState(() => _cart.clear());
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favorites.contains(productId)) {
        _favorites.remove(productId);
      } else {
        _favorites.add(productId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      BoutiqueHomeTab(
        favorites: _favorites,
        onToggleFavorite: _toggleFavorite,
        onAddToCart: _addToCart,
      ),
      FavoritesTab(
        favorites: _favorites,
        onToggleFavorite: _toggleFavorite,
        onAddToCart: _addToCart,
      ),
      CartTab(
        cart: _cart,
        subtotal: _cartSubtotal,
        onUpdateQuantity: _updateQuantity,
        onClearCart: _clearCart,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text(
              'MAISON DU CHOCOLAT',
              style: TextStyle(
                letterSpacing: 3.0,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.goldLux,
              ),
            ),
            Text(
              'HAUTE CHOCOLATERIE • GENÈVE & SÃO PAULO',
              style: TextStyle(
                letterSpacing: 1.5,
                fontSize: 9,
                color: AppColors.goldLight.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () => setState(() => _currentIndex = 2),
              ),
              if (_totalCartItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.truffleRed,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$_totalCartItems',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.surfaceDark,
        indicatorColor: AppColors.goldLux.withValues(alpha: 0.2),
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined, color: AppColors.textMuted),
            selectedIcon: Icon(Icons.storefront, color: AppColors.goldLux),
            label: 'Boutique',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _favorites.isNotEmpty,
              label: Text('${_favorites.length}'),
              backgroundColor: AppColors.goldLux,
              child: const Icon(Icons.favorite_border, color: AppColors.textMuted),
            ),
            selectedIcon: const Icon(Icons.favorite, color: AppColors.truffleRed),
            label: 'Desejos',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _totalCartItems > 0,
              label: Text('$_totalCartItems'),
              backgroundColor: AppColors.truffleRed,
              child: const Icon(Icons.shopping_bag_outlined, color: AppColors.textMuted),
            ),
            selectedIcon: const Icon(Icons.shopping_bag, color: AppColors.goldLux),
            label: 'Sacola',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ABA 1: VITRINE PRINCIPAL
// ============================================================================
class BoutiqueHomeTab extends StatefulWidget {
  final Set<String> favorites;
  final Function(String) onToggleFavorite;
  final Function(ChocolateProduct, {int qty}) onAddToCart;

  const BoutiqueHomeTab({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  State<BoutiqueHomeTab> createState() => _BoutiqueHomeTabState();
}

class _BoutiqueHomeTabState extends State<BoutiqueHomeTab> {
  String _selectedCategory = 'Todos';
  String _searchQuery = '';

  final List<String> _categories = [
    'Todos',
    'Clássicos',
    'Trufas',
    'Intensos',
    'Presentes',
  ];

  List<ChocolateProduct> get _filteredProducts {
    return kCatalog.where((p) {
      final matchesCat =
          _selectedCategory == 'Todos' || p.category == _selectedCategory;
      final matchesSearch = p.name
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          p.collection.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCat && matchesSearch;
    }).toList();
  }

  void _openProductDetail(ChocolateProduct product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProductDetailSheet(
        product: product,
        isFavorite: widget.favorites.contains(product.id),
        onToggleFavorite: () => widget.onToggleFavorite(product.id),
        onAddToCart: (qty) => widget.onAddToCart(product, qty: qty),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return CustomScrollView(
      slivers: [
        // Banner Hero
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [AppColors.surfaceDark, AppColors.surfaceElevated],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: AppColors.goldLux.withValues(alpha: 0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.goldLux),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'COLEÇÃO EXCLUSIVA',
                    style: TextStyle(
                      color: AppColors.goldLux,
                      fontSize: 10,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'A Arte do Cacau\nExtra Fino',
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Receitas artesanais com amêndoas selecionadas e acabamento em ouro.',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.goldLux,
                    foregroundColor: AppColors.backgroundDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() => _selectedCategory = 'Presentes');
                  },
                  icon: const Icon(Icons.card_giftcard, size: 18),
                  label: const Text(
                    'EXPLORAR PRESENTES',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Barra de Pesquisa
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              style: const TextStyle(color: AppColors.textLight),
              decoration: InputDecoration(
                hintText: 'Buscar trufas, tabletes, presentes...',
                hintStyle: const TextStyle(color: AppColors.textMuted),
                prefixIcon:
                    const Icon(Icons.search, color: AppColors.goldLux),
                filled: true,
                fillColor: AppColors.surfaceDark,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.2)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.2)),
                ),
              ),
            ),
          ),
        ),

        // Categorias
        SliverToBoxAdapter(
          child: SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppColors.goldLux,
                    backgroundColor: AppColors.surfaceDark,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.backgroundDark
                          : AppColors.textLight,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.goldLux
                            : AppColors.goldLux.withValues(alpha: 0.2),
                      ),
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  ),
                );
              },
            ),
          ),
        ),

        // Grid de Produtos
        if (products.isEmpty)
          const SliverFillRemaining(
            child: Center(
              child: Text(
                'Nenhuma iguaria encontrada para esta busca.',
                style: TextStyle(color: AppColors.textMuted),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.70,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = products[index];
                  final isFav = widget.favorites.contains(product.id);

                  return ProductCard(
                    product: product,
                    isFavorite: isFav,
                    onTap: () => _openProductDetail(product),
                    onToggleFavorite: () => widget.onToggleFavorite(product.id),
                    onQuickAdd: () => widget.onAddToCart(product),
                  );
                },
                childCount: products.length,
              ),
            ),
          ),
      ],
    );
  }
}

// ============================================================================
// CARD DE PRODUTO
// ============================================================================
class ProductCard extends StatelessWidget {
  final ChocolateProduct product;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorite;
  final VoidCallback onQuickAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onTap,
    required this.onToggleFavorite,
    required this.onQuickAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.goldLux.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem do Produto (Agora ocupa 60% da altura do card)
            Expanded(
              flex: 6,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(18)),
                    child: Image.network(
                      product.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppColors.surfaceElevated,
                        child: const Center(
                          child: Icon(Icons.broken_image, color: AppColors.textMuted),
                        ),
                      ),
                    ),
                  ),
                  if (product.isBestSeller)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundDark,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.goldLux),
                        ),
                        child: const Text(
                          'BEST SELLER',
                          style: TextStyle(
                            color: AppColors.goldLux,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundDark.withValues(alpha: 0.75),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite
                              ? AppColors.truffleRed
                              : AppColors.goldLux,
                          size: 18,
                        ),
                        onPressed: onToggleFavorite,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Informações Compactas (Ocupa os 40% restantes sem sobras)
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.collection.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 8.5,
                            letterSpacing: 1.1,
                            color: AppColors.goldLux,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${product.cocoaPercentage}% Cacau • ${product.weight}',
                              style: const TextStyle(
                                fontSize: 9.5,
                                color: AppColors.textMuted,
                              ),
                            ),
                            Text(
                              'R\$ ${product.price.toStringAsFixed(2).replaceAll('.', ',')}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.goldLux,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: onQuickAdd,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColors.goldLux,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: AppColors.backgroundDark,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// MODAL DE DETALHES DO PRODUTO
// ============================================================================
class ProductDetailSheet extends StatefulWidget {
  final ChocolateProduct product;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final Function(int qty) onAddToCart;

  const ProductDetailSheet({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  State<ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends State<ProductDetailSheet> {
  int _quantity = 1;
  late bool _fav;

  @override
  void initState() {
    super.initState();
    _fav = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: AppColors.goldLux, width: 0.5)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  p.imageUrl,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.collection.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.goldLux,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textLight,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Intensidade: ${p.cocoaPercentage}% Cacau • Peso: ${p.weight}',
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  _fav ? Icons.favorite : Icons.favorite_border,
                  color: _fav ? AppColors.truffleRed : AppColors.goldLux,
                ),
                onPressed: () {
                  setState(() => _fav = !_fav);
                  widget.onToggleFavorite();
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'NOTAS DE DEGUSTAÇÃO',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: AppColors.goldLux,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            p.description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.goldLux.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 18, color: AppColors.textLight),
                      onPressed: _quantity > 1
                          ? () => setState(() => _quantity--)
                          : null,
                    ),
                    Text(
                      '$_quantity',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.textLight,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, size: 18, color: AppColors.textLight),
                      onPressed: () => setState(() => _quantity++),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.goldLux,
                    foregroundColor: AppColors.backgroundDark,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    widget.onAddToCart(_quantity);
                  },
                  child: Text(
                    'ADICIONAR • R\$ ${(p.price * _quantity).toStringAsFixed(2).replaceAll('.', ',')}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ABA 2: LISTA DE DESEJOS
// ============================================================================
class FavoritesTab extends StatelessWidget {
  final Set<String> favorites;
  final Function(String) onToggleFavorite;
  final Function(ChocolateProduct) onAddToCart;

  const FavoritesTab({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final favProducts =
        kCatalog.where((p) => favorites.contains(p.id)).toList();

    if (favProducts.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 64, color: AppColors.goldLux),
            SizedBox(height: 16),
            Text(
              'Sua seleção de desejos está vazia',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textLight,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Explore nossa boutique e salve seus chocolates favoritos.',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: favProducts.length,
      itemBuilder: (context, index) {
        final p = favProducts[index];
        return Card(
          color: AppColors.surfaceDark,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.2)),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(p.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
            ),
            title: Text(
              p.name,
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textLight),
            ),
            subtitle: Text(
              'R\$ ${p.price.toStringAsFixed(2).replaceAll('.', ',')} • ${p.weight}',
              style: const TextStyle(color: AppColors.goldLux),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.delete_outline,
                      color: AppColors.truffleRed),
                  onPressed: () => onToggleFavorite(p.id),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.goldLux,
                    foregroundColor: AppColors.backgroundDark,
                  ),
                  onPressed: () => onAddToCart(p),
                  child: const Text('Comprar'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ============================================================================
// ABA 3: SACOLA E CHECKOUT
// ============================================================================
class CartTab extends StatefulWidget {
  final List<CartItem> cart;
  final double subtotal;
  final Function(String, int) onUpdateQuantity;
  final VoidCallback onClearCart;

  const CartTab({
    super.key,
    required this.cart,
    required this.subtotal,
    required this.onUpdateQuantity,
    required this.onClearCart,
  });

  @override
  State<CartTab> createState() => _CartTabState();
}

class _CartTabState extends State<CartTab> {
  bool _giftWrap = true;
  String _giftMessage = '';
  String _couponCode = '';
  double _discountRate = 0.0;

  void _applyCoupon() {
    if (_couponCode.trim().toUpperCase() == 'CACAU15') {
      setState(() => _discountRate = 0.15);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cupom CACAU15 aplicado: 15% de desconto!'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cupom inválido. Experimente: CACAU15'),
          backgroundColor: AppColors.truffleRed,
        ),
      );
    }
  }

  void _finishCheckout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.goldLux),
        ),
        title: const Column(
          children: [
            Icon(Icons.verified, color: AppColors.goldLux, size: 54),
            SizedBox(height: 12),
            Text(
              'Pedido Confirmado!',
              style: TextStyle(
                color: AppColors.textLight,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        content: Text(
          'Seus chocolates estão sendo preparados em embalagem térmica especial.'
          '${_giftWrap ? "\n\nInclui sacola de presente dourada e cartão personalizado." : ""}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textMuted),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldLux,
                foregroundColor: AppColors.backgroundDark,
              ),
              onPressed: () {
                widget.onClearCart();
                Navigator.pop(context);
              },
              child: const Text('CONCLUIR'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cart.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined,
                size: 64, color: AppColors.goldLux),
            SizedBox(height: 16),
            Text(
              'Sua sacola está vazia',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textLight,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Adicione trufas, tabletes ou presentes para continuar.',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ],
        ),
      );
    }

    final discount = widget.subtotal * _discountRate;
    final total = widget.subtotal - discount;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ...widget.cart.map((item) {
                return Card(
                  color: AppColors.surfaceDark,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.2)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(item.product.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.product.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.textLight,
                                ),
                              ),
                              Text(
                                'R\$ ${item.totalPrice.toStringAsFixed(2).replaceAll('.', ',')}',
                                style: const TextStyle(
                                  color: AppColors.goldLux,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline, color: AppColors.textMuted),
                              onPressed: () =>
                                  widget.onUpdateQuantity(item.product.id, -1),
                            ),
                            Text(
                              '${item.quantity}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textLight),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline, color: AppColors.textMuted),
                              onPressed: () =>
                                  widget.onUpdateQuantity(item.product.id, 1),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 8),

              // Embalagem de Presente
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.goldLux.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      activeColor: AppColors.goldLux,
                      title: const Text(
                        'Embalagem de Presente Maison',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textLight),
                      ),
                      subtitle: const Text(
                        'Sacola rígida com fita de cetim e cartão (Cortesia)',
                        style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                      value: _giftWrap,
                      onChanged: (val) => setState(() => _giftWrap = val),
                    ),
                    if (_giftWrap)
                      TextField(
                        onChanged: (val) => _giftMessage = val,
                        style: const TextStyle(color: AppColors.textLight),
                        decoration: InputDecoration(
                          hintText: 'Escreva uma dedicatória para o cartão...',
                          hintStyle: const TextStyle(color: AppColors.textMuted),
                          filled: true,
                          fillColor: AppColors.surfaceElevated,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Cupom de Desconto
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (val) => _couponCode = val,
                      style: const TextStyle(color: AppColors.textLight),
                      decoration: InputDecoration(
                        hintText: 'Cupom (ex: CACAU15)',
                        hintStyle: const TextStyle(color: AppColors.textMuted),
                        filled: true,
                        fillColor: AppColors.surfaceDark,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.3)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: AppColors.goldLux.withValues(alpha: 0.3)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceElevated,
                      foregroundColor: AppColors.goldLux,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: AppColors.goldLux),
                      ),
                    ),
                    onPressed: _applyCoupon,
                    child: const Text('APLICAR'),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Resumo e Finalização
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceDark,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: const Border(top: BorderSide(color: AppColors.goldLux, width: 0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 12,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Subtotal',
                        style: TextStyle(color: AppColors.textMuted)),
                    Text(
                      'R\$ ${widget.subtotal.toStringAsFixed(2).replaceAll('.', ',')}',
                      style: const TextStyle(color: AppColors.textLight),
                    ),
                  ],
                ),
                if (_discountRate > 0) ...[
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Desconto (15%)',
                          style: TextStyle(color: Colors.greenAccent)),
                      Text(
                        '- R\$ ${discount.toStringAsFixed(2).replaceAll('.', ',')}',
                        style: const TextStyle(color: Colors.greenAccent),
                      ),
                    ],
                  ),
                ],
                const Divider(color: AppColors.surfaceElevated, height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'TOTAL',
                      style: TextStyle(
                        color: AppColors.goldLux,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'R\$ ${total.toStringAsFixed(2).replaceAll('.', ',')}',
                      style: const TextStyle(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.goldLux,
                      foregroundColor: AppColors.backgroundDark,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _finishCheckout,
                    child: const Text(
                      'FINALIZAR PEDIDO',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}