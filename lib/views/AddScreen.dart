import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class AddCarScreen extends StatelessWidget {
  const AddCarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = TextEditingController();
    final plate = TextEditingController();
    final year = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text('add'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            TextField(
              controller: model,
              decoration: const InputDecoration(
                labelText: "موديل السيارة",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: plate,
              decoration: const InputDecoration(
                labelText: "رقم اللوحة",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: year,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "سنة الصنع",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: Colors.amber,
              ),
              onPressed: () => Get.find<AppController>()
                  .addCar(model.text, plate.text, year.text),
              child: Text('add_to_garage'.tr,
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}