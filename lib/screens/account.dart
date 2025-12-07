import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {

    const String userName = "محمد غانم";
    const String userEmail = "m7md9094@gmail.com";
    const String userCity = "الرياض، المملكة العربية السعودية";

    return Scaffold(
      appBar: AppBar(

        title: const Text(""),

        backgroundColor: Colors.black54,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [

          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: ListTile(
                // الصورة الشخصية (Avatar)
                leading: const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.blueGrey,

                  child: Text(
                    "M",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                // الاسم
                title: const Text(
                  userName,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                // البريد الإلكتروني
                subtitle: Text(userEmail),
                trailing: const Icon(Icons.edit, color: Colors.grey),
                onTap: () {
                  // الانتقال إلى صفحة تعديل الملف الشخصي
                },
              ),
            ),
          ),

          const Divider(height: 30),

          // 🏡 قسم المعلومات الإضافية
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              "📍 معلومات إضافية",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.location_on, color: Colors.teal),
            title: const Text("المدينة الحالية"),
            subtitle: const Text("اليمن"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.phone, color: Colors.orange),
            title: const Text("رقم الهاتف"),
            subtitle: const Text(" 781158507"),
            onTap: () {},
          ),

          const Divider(),

          // ⚙️ قسم الإعدادات
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              "الإعدادات العامة",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.settings, color: Colors.grey),
            title: const Text("تعديل الإعدادات"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("تسجيل الخروج"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}