import 'package:flutter/material.dart';

// نموذج بيانات بسيط لتمثيل منتج في السلة
class CartItem {
  final String name;
  final double price;
  final int quantity;
  final IconData icon; // لتمثيل صورة بسيطة

  const CartItem({required this.name, required this.price, required this.quantity, required this.icon});
}

// قائمة المنتجات الافتراضية في السلة
const List<CartItem> dummyCartItems = [
  CartItem(name: "وحدة تحكم لاسلكية", price: 60.00, quantity: 1, icon: Icons.videogame_asset),
  CartItem(name: "ماوس ألعاب ضوئي", price: 35.00, quantity: 2, icon: Icons.mouse),
  CartItem(name: "سماعات أذن (Buds)", price: 15.00, quantity: 3, icon: Icons.headset),
];

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // دالة لحساب الإجمالي الكلي
  double _calculateTotal() {
    double total = 0;
    for (var item in dummyCartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final double subtotal = _calculateTotal();
    const double shippingCost = 15.00;
    final double grandTotal = subtotal + shippingCost;

    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
        backgroundColor: Colors.black54,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 1. قائمة المنتجات
          Expanded(
            child: ListView.builder(
              itemCount: dummyCartItems.length,
              itemBuilder: (context, index) {
                final item = dummyCartItems[index];
                return ListTile(
                  leading: Icon(item.icon, color: Colors.blueGrey),
                  title: Text(item.name),
                  subtitle: Text("${item.quantity} x \$${item.price.toStringAsFixed(2)}"),
                  trailing: Text(
                    "\$${(item.price * item.quantity).toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onTap: () {},
                );
              },
            ),
          ),

          // 2. ملخص الفاتورة (Checkout Summary)
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: const BoxDecoration(
              color: Colors.black54,
              border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
            ),
            child: Column(
              children: [
                // الإجمالي الفرعي
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("الإجمالي الفرعي:", style: TextStyle(fontSize: 16)),
                    Text("\$${subtotal.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 8),
                // تكلفة الشحن
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("تكلفة الشحن:", style: TextStyle(fontSize: 16)),
                    Text("\$15", style: TextStyle(fontSize: 16)),
                  ],
                ),
                const Divider(),
                // الإجمالي الكلي
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("الإجمالي الكلي:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(
                      "\$${grandTotal.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // زر إتمام الشراء
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      print("Proceeding to checkout for: \$${grandTotal.toStringAsFixed(2)}");
                      // منطق إتمام الشراء
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.deepPurple, // استخدام لون مميز
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "إتمام عملية الشراء",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}