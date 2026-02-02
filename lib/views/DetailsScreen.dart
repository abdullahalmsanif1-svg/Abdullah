import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class DetailsScreen extends StatelessWidget {
  final Map car;
  const DetailsScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(car['model'] ?? '')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified, size: 100, color: Colors.amber),
                const SizedBox(height: 20),
                Text(
                  car['model'] ?? '',
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Colors.amber),
                ),
                const Divider(color: Colors.white24),
                const SizedBox(height: 10),
                Text("رقم اللوحة: ${car['plate']}",
                    style: const TextStyle(fontSize: 20)),
                Text("السنة: ${car['year'] ?? '-'}",
                    style: const TextStyle(fontSize: 18, color: Colors.grey)),
                const SizedBox(height: 40),
                IconButton(
                  icon: const Icon(Icons.delete_forever,
                      color: Colors.red, size: 40),
                  onPressed: () async {
                    await Get.find<AppController>().deleteCar(car['id']);
                    Get.back();
                  },
                ),
                const Text("حذف السجل", style: TextStyle(color: Colors.red)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}