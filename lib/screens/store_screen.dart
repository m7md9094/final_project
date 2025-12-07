import 'package:flutter/material.dart';
import '../theme_constants.dart';
// تعريف هيكل المنتج
class Product {
  final String title;
  final String genre;
  final double price;
  final bool isFlashDeal;

  Product({
    required this.title,
    required this.genre,
    required this.price,
    this.isFlashDeal = false,
  });
}

class StoreScreen extends StatelessWidget {
   StoreScreen({super.key});

  // ⬅️ هنا يتم تعريف قوائم المنتجات المخصصة
  final List<Product> bestSellers =  [
    Product(title: "blade Runner 2077", genre: "FPS / RPG", price: 69.99),
    Product(title: "Mechanical Keyboard X", genre: "Hardware", price: 129.00),
    Product(title: "Lost Lands: Origins", genre: "Adventure", price: 49.99),
  ];

  final List<Product> flashDeals =  [
    Product(title: "Cyber Mouse Pro", genre: "Accessory", price: 29.99, isFlashDeal: true),
    Product(title: "Old Game Classic", genre: "Indie", price: 9.99, isFlashDeal: true),
    Product(title: "farm Simulator", genre: "Simulator", price: 19.99, isFlashDeal: true),
  ];
  // -----------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: <Widget>[
          // 1. شريط البحث (Search Bar)
          SliverAppBar(
            pinned: true,

            title: _buildSearchBar(),
            toolbarHeight: 80,
            backgroundColor: kBackgroundColor,
          ),

          SliverList(
            delegate: SliverChildListDelegate(
              [
                // 2. إضاءة الأسبوع (Hero Banner)
                _buildSectionTitle(context, "WEEKLY SPOTLIGHT", true),
                _buildHeroBanner(context),
                const SizedBox(height: 30),

                // 3. قائمة الصفقات السريعة (Flash Deals)
                _buildSectionTitle(context, "FLASH DEALS", true),
                _buildHorizontalProductList(context, products: flashDeals, isFlashDeal: true),
                const SizedBox(height: 30),

                // 4. قائمة الأكثر مبيعاً (Best Sellers)
                _buildSectionTitle(context, "BEST SELLERS"),
                _buildHorizontalProductList(context, products: bestSellers),
                const SizedBox(height: 30),

                // 5. اختر منصتك (Shop by Platform)
                _buildSectionTitle(context, "CHOOSE YOUR PLATFORM"),
                _buildPlatformSelector(),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ⬅️ بناء شريط البحث
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Search for Loot...",
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
          icon: Icon(Icons.search, color: Colors.grey),
        ),
      ),
    );
  }

  // ⬅️ بناء بانر العرض الرئيسي
  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      height: 180,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        gradient: kNeonGradient,
        borderRadius: BorderRadius.circular(15),
      ),
      alignment: Alignment.center,
      child: const Text(
        "PRE-ORDER: NEXT GEN TITLE",
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1.5),
      ),
    );
  }

  // ⬅️ بناء قوائم المنتجات الأفقية
  Widget _buildHorizontalProductList(BuildContext context, {required List<Product> products, bool isFlashDeal = false}) {
    return SizedBox(
      height: isFlashDeal ? 250 : 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return _buildProductCard(products[index], isFlashDeal: isFlashDeal);
        },
      ),
    );
  }

  // ⬅️ بناء بطاقة المنتج
  Widget _buildProductCard(Product product, {bool isFlashDeal = false}) {
    // تحديد السعر بعد الخصم (وهمي)
    final discountedPrice = (product.price * 0.5).toStringAsFixed(2);
    final originalPrice = product.price.toStringAsFixed(2);

    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(color: Colors.blueGrey.shade800, borderRadius: const BorderRadius.vertical(top: Radius.circular(10))),
            alignment: Alignment.center,
            child: const Icon(Icons.gamepad_outlined, color: Colors.white30, size: 40),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), overflow: TextOverflow.ellipsis),
                Text(product.genre, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                const SizedBox(height: 5),

                if (isFlashDeal)
                  Text("\$${originalPrice}", style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey, fontSize: 12)),

                ShaderMask(
                  shaderCallback: (Rect bounds) => kNeonGradient.createShader(bounds),
                  blendMode: BlendMode.srcIn,
                  child: Text(
                    isFlashDeal ? "\$${discountedPrice}" : "\$${originalPrice}",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
                  ),
                ),

                if (isFlashDeal)
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(color: Colors.red.shade900.withOpacity(0.7), borderRadius: BorderRadius.circular(5)),
                    child: const Text("🔥 02:30:15", style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ⬅️ بناء صفحة اختيار المنصة
  Widget _buildPlatformSelector() {
    final List<Map<String, dynamic>> platforms = [
      {"icon": Icons.computer, "name": "PC Master Race"},
      {"icon": Icons.gamepad, "name": "PlayStation 5"},
      {"icon": Icons.sports_handball, "name": "Xbox Series X"},
      {"icon": Icons.switch_access_shortcut_add, "name": "Nintendo"},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: platforms.length,
        itemBuilder: (context, index) {
          final platform = platforms[index];
          return Container(
            width: 85,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            child: Column(
              children: [
                ShaderMask(
                  shaderCallback: (Rect bounds) => kNeonGradient.createShader(bounds),
                  blendMode: BlendMode.srcIn,
                  child: Icon(platform["icon"] as IconData, size: 50),
                ),
                const SizedBox(height: 4),
                Text(platform["name"] as String, style: const TextStyle(fontSize: 10, color: Colors.white70)),
              ],
            ),
          );
        },
      ),
    );
  }

  // ⬅️ بناء عناوين الأقسام
  Widget _buildSectionTitle(BuildContext context, String title, [bool withAccent = false]) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: withAccent ? kAccentColor : Colors.white),
          ),
          const Text("See All >", style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}