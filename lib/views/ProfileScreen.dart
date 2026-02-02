import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();

    return Scaffold(
      appBar: AppBar(title: Text('profile'.tr)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 70,
              backgroundColor: Colors.amber,
              child: Icon(Icons.person, size: 70, color: Colors.black),
            ),
            const SizedBox(height: 25),
            Obx(() => Text(c.userName.value,
                style:
                const TextStyle(fontSize: 32, fontWeight: FontWeight.bold))),
            const SizedBox(height: 10),
            Text('developer'.tr,
                style: const TextStyle(
                    fontSize: 18,
                    color: Colors.amber,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 50),
            const Text("Care Car Pro System v3.0",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}