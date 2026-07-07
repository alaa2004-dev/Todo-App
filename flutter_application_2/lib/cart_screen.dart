import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // قائمة المنتجات في السلة
  List<Map<String, dynamic>> cartItems = [
    {"name": "سكر", "price": 10, "quantity": 1},
    {"name": "زيت", "price": 20, "quantity": 2},
  ];

  // حساب المجموع الكلي
  double get totalPrice {
    double total = 0;
    for (var item in cartItems) {
      total += item["price"] * item["quantity"];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سلة المشتريات")),
      body: cartItems.isEmpty
          ? const Center(child: Text("السلة فارغة"))
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                var item = cartItems[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(item["name"]),
                    subtitle: Text("السعر: ${item["price"]} شيكل"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              if (item["quantity"] > 1) {
                                item["quantity"]--;
                              }
                            });
                          },
                        ),
                        Text("${item["quantity"]}"),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              item["quantity"]++;
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              cartItems.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("تم إرسال الطلب، المجموع: $totalPrice شيكل"),
              ),
            );
          },
          child: Text("إتمام الطلب - $totalPrice شيكل"),
        ),
      ),
    );
  }
}
