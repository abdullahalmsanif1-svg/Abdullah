import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import 'AddScreen.dart';
import 'DetailsScreen.dart';
import 'LoginScreen.dart';
import 'ProfileScreen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('app_name'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF121212),
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.black),
              accountName: Obx(() => Text(c.userName.value,
                  style: const TextStyle(
                      color: Colors.amber, fontWeight: FontWeight.bold))),
              accountEmail: Text('developer'.tr,
                  style: const TextStyle(color: Colors.white70)),
              currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.person, color: Colors.black)),
            ),
            ListTile(
              leading: const Icon(Icons.language, color: Colors.amber),
              title: Text('lang'.tr),
              onTap: () {
                final current = Get.locale?.languageCode ?? 'ar';
                Get.updateLocale(current == 'ar'
                    ? const Locale('en')
                    : const Locale('ar'));
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.amber),
              title: Text('profile'.tr),
              onTap: () => Get.to(() => const ProfileScreen()),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text('logout'.tr),
              onTap: () => Get.offAll(() => const LoginScreen()),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      body: Obx(() {
        if (c.cars.isEmpty) {
          return Center(
              child: Text('garage_empty'.tr,
                  style: const TextStyle(color: Colors.grey)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: c.cars.length,
          itemBuilder: (ctx, i) => Card(
            child: ListTile(
              leading: const Icon(Icons.directions_car_filled,
                  color: Colors.amber, size: 30),
              title: Text(c.cars[i]['model'],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text("Plate: ${c.cars[i]['plate']}",
                  style: const TextStyle(color: Colors.white70)),
              onTap: () => Get.to(() => DetailsScreen(car: c.cars[i])),
            ),
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: () => Get.to(() => const AddCarScreen()),
        child: const Icon(Icons.add, color: Colors.black, size: 30),
      ),
    );
  }
}