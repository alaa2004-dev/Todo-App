import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  final List<Map<String, dynamic>> orders = const [
    {"id": 1, "date": "2026-06-04", "total": 50, "status": "قيد التنفيذ"},
    {"id": 2, "date": "2026-06-01", "total": 80, "status": "تم التوصيل"},
    {"id": 3, "date": "2026-05-28", "total": 30, "status": "تم التوصيل"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("طلباتي")),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          var order = orders[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(child: Text("${order["id"]}")),
              title: Text("طلب رقم ${order["id"]}"),
              subtitle: Text(
                "التاريخ: ${order["date"]}\nالمجموع: ${order["total"]} شيكل",
              ),
              trailing: Text(
                order["status"],
                style: TextStyle(
                  color: order["status"] == "قيد التنفيذ"
                      ? Colors.orange
                      : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
