import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'cart_screen.dart';
import 'settings_screen.dart';
import 'profile_screen.dart'; // ✅ شاشة الحساب

void main() {
  runApp(const DeliveryApp());
}

class DeliveryApp extends StatelessWidget {
  const DeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق المونة',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: Colors.green, // ✅ لون الأيقونة المختارة
          unselectedItemColor: Colors.brown, // ✅ لون الأيقونات غير المختارة
          showSelectedLabels: true, // ✅ إظهار النص تحت الأيقونة المختارة
          showUnselectedLabels: true, // ✅ إظهار النص تحت الأيقونات غير المختارة
        ),
      ),
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'), // اللغة الافتراضية عربية
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar'), // العربية
        Locale('en'), // الإنجليزية (اختياري)
      ],
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    OrdersScreen(),
    SettingsScreen(),
    ProfileScreen(), // ✅ أضفنا شاشة الحساب
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        showSelectedLabels: true, // ✅ النص تحت الأيقونة المختارة
        showUnselectedLabels: true, // ✅ النص تحت الأيقونات غير المختارة
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "طلباتي"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "الإعدادات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "حسابي",
          ), // ✅ زر الحساب
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {"name": "سكر", "price": 10, "icon": Icons.cake},
    {"name": "زيت", "price": 20, "icon": Icons.local_drink},
    {"name": "رز", "price": 15, "icon": Icons.rice_bowl},
    {"name": "شاي", "price": 8, "icon": Icons.local_cafe},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تطبيق المونة")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(product["icon"], color: Colors.brown, size: 32),
              title: Text(
                product["name"],
                style: const TextStyle(fontSize: 18),
              ),
              subtitle: Text("${product["price"]} شيكل"),
              trailing: ElevatedButton(
                child: const Text("اطلب"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${product["name"]} أُضيف للسلة")),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CartScreen()),
          );
        },
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("طلباتي")),
      body: const Center(child: Text("هنا رح يظهر سجل الطلبات")),
    );
  }
}
