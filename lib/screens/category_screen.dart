import 'package:flutter/material.dart';

// تعريف الألوان الافتراضية إذا لم تكن AppColors متاحة في هذا الملف
class AppColors {
  static const Color primaryBrand = Color(0xFF4C15A6);
  static const Color accentColor = Color(0xFF9F26B8);
}

// نموذج بيانات بسيط للأقسام
class Category {
  final String title;
  final IconData icon;
  final Color color;

  const Category({required this.title, required this.icon, required this.color});
}

// قائمة الأقسام لمتجر ألعاب وإلكترونيات
const List<Category> categories = [
  Category(title: "وحدات التحكم", icon: Icons.videogame_asset, color: Colors.blue),
  Category(title: "ألعاب الفيديو", icon: Icons.sports_esports, color: Colors.green),
  Category(title: "أجهزة الحاسوب", icon: Icons.laptop_mac, color: Colors.redAccent),
  Category(title: "شاشات", icon: Icons.monitor, color: Colors.deepPurple),
  Category(title: "سماعات ورأس", icon: Icons.headset_mic, color: Colors.orange),
  Category(title: "ملحقات", icon: Icons.mouse, color: Colors.teal),
  Category(title: "كيابل وشواحن", icon: Icons.cable, color: Colors.brown),
  Category(title: "العروض الخاصة", icon: Icons.local_offer, color: AppColors.primaryBrand),
];

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  // مكون يمثل بطاقة القسم الواحدة
  Widget _buildCategoryCard(Category category) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          // يمكن إضافة منطق التنقل إلى صفحة تفاصيل القسم هنا

        },
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                category.icon,
                size: 40,
                color: category.color, // لون الأيقونة
              ),
              const SizedBox(height: 10),
              Text(
                category.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
        backgroundColor: Colors.black54,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      // استخدام GridView لعرض البطاقات بشكل شبكي جميل
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // عرض بطاقتين في كل صف
            crossAxisSpacing: 10, // مسافة أفقية بين البطاقات
            mainAxisSpacing: 10,  // مسافة عمودية بين البطاقات
            childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع للبطاقة
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return _buildCategoryCard(categories[index]);
          },
        ),
      ),
    );
  }
}