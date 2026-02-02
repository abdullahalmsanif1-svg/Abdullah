import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final u = TextEditingController();
    final p = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text('signup'.tr), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Icon(Icons.security, size: 80, color: Colors.amber),
            const SizedBox(height: 30),
            TextField(
              controller: u,
              decoration: const InputDecoration(
                labelText: "اسم المستخدم الجديد",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: p,
              decoration: const InputDecoration(
                labelText: "كلمة المرور",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.amber,
              ),
              onPressed: () => Get.find<AppController>().register(u.text, p.text),
              child: Text('signup'.tr,
                  style: const TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}