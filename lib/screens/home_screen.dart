import 'package:flutter/material.dart';
import '../theme_constants.dart';
import 'store_screen.dart'; // تأكد من استيراد الشاشات الأخرى هنا
import 'category_screen.dart';
import 'account.dart';
import 'cart_screen.dart';


// Placeholder Widgets لتبسيط الكود
class GearScreen extends StatelessWidget {
  const GearScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("GEAR / CATEGORIES", style: TextStyle(fontSize: 28, color: Colors.white)));
  }
}

class LootScreen extends StatelessWidget {
  const LootScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("MY LOOT / CART", style: TextStyle(fontSize: 28, color: Colors.white)));
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  // قائمة صفحات التطبيق الداخلية (Store, Gear, Loot, Avatar)
  final List<Widget> pages =  [
    StoreScreen(),
    CategoryScreen(),
    CartScreen(),
    AccountScreen()

  ];

  // دالة مساعدة لإنشاء أيقونة متدرجة
  Widget _buildGradientIcon(IconData icon) {
    return ShaderMask(
      shaderCallback: (Rect bounds) => kNeonGradient.createShader(bounds),
      blendMode: BlendMode.srcIn,
      child: Icon(icon, size: 28),
    );
  }

  // دالة مساعدة لبناء عنصر الناف بار
  BottomNavigationBarItem _buildNavItem(IconData icon, IconData activeIcon, String label) {
    return BottomNavigationBarItem(
      icon: Padding(padding: const EdgeInsets.only(bottom: 5), child: Icon(icon, size: 24)),
      activeIcon: Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: _buildGradientIcon(activeIcon),
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white10, width: 1)),
          color: kCardColor,
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) => setState(() => selectedIndex = index),
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: kAccentColor,
          unselectedItemColor: Colors.grey.shade600,

          items: [
            _buildNavItem(Icons.sports_esports_outlined, Icons.sports_esports, "Store"),
            _buildNavItem(Icons.grid_view, Icons.grid_view_rounded, "Gear"),
            _buildNavItem(Icons.shopping_bag_outlined, Icons.shopping_bag, "My Loot"),
            _buildNavItem(Icons.person_outline, Icons.person, "Avatar"),
          ],
        ),
      ),
    );
  }
}