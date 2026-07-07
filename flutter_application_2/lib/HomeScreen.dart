import 'package:flutter/material.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {"name": "سكر", "price": 10, "image": "assets/images/sugar.png"},
    {"name": "زيت", "price": 20, "image": "assets/images/oil.png"},
    {"name": "رز", "price": 15, "image": "assets/images/rice.png"},
    {"name": "شاي", "price": 8, "image": "assets/images/tea.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تطبيق المونة")),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,          // ✅ خليهم جنب بعض (عمودين)
          childAspectRatio: 0.75,     // ✅ نسبة العرض للطول
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Image.asset(
                    product["image"],
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product["name"],
