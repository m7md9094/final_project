import 'package:flutter/material.dart';
import '../theme_constants.dart';
import 'home_screen.dart'; // ⬅️ استيراد الشاشة الرئيسية

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _loginStatus = 'Ready to log in.';

  // قاعدة بيانات وهمية
  final Map<String, String> _userDatabase = {
    'gamer123': 'securepass',
    'proplayer': '12345678',
  };

  void _handleLogin() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (_userDatabase.containsKey(username) && _userDatabase[username] == password) {
      // ⬅️ منطق الانتقال الناجح:
      // استخدام pushReplacement لمنع العودة لصفحة الدخول بزر الرجوع
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );

    } else {
      // منطق فشل الدخول
      setState(() {
        _loginStatus = 'Login Failed: Invalid username or password.';
      });
      // يمكن أيضاً عرض SnackBar أو AlertDialog هنا
    }
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: const Text("AVATAR LOGIN", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ShaderMask(
              shaderCallback: (Rect bounds) => kNeonGradient.createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: const Icon(Icons.person_pin, size: 100, color: Colors.white),
            ),
            const SizedBox(height: 30),
            _buildInputField(controller: _usernameController, hintText: 'Gamer Tag / Username', icon: Icons.person_outline),
            const SizedBox(height: 20),
            _buildInputField(controller: _passwordController, hintText: 'Password', icon: Icons.lock_outline, isPassword: true),
            const SizedBox(height: 30),
            _buildLoginButton(),
            const SizedBox(height: 20),
            Text(
              _loginStatus,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _loginStatus.contains('Failed') ? Colors.redAccent : Colors.transparent, // إخفاء النص عند النجاح
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // الدوال المساعدة (InputField, LoginButton) هي كما كانت في الكود السابق.

  Widget _buildInputField({required TextEditingController controller, required String hintText, required IconData icon, bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: kAccentColor),
        filled: true,
        fillColor: kCardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: kAccentColor, width: 2)),
      ),
    );
  }

  Widget _buildLoginButton() {
    return InkWell(
      onTap: _handleLogin,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          gradient: kNeonGradient,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(color: kAccentColor.withOpacity(0.4), blurRadius: 10),
          ],
        ),
        alignment: Alignment.center,
        child: const Text(
          "LOGIN / ACCESS AVATAR",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}