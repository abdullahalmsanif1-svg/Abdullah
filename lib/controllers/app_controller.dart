import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../database/db_helper.dart';
import '../views/home_screen.dart';

class AppController extends GetxController {
  final _dbHelper = DBHelper.instance;

  var cars = <Map<String, dynamic>>[].obs;
  var userName = "Guest".obs;

  @override
  void onInit() {
    super.onInit();
    fetchCars();
  }

  // ========== Auth ==========
  Future<void> register(String u, String p) async {
    if (u.trim().isEmpty || p.trim().isEmpty) return;

    final db = await _dbHelper.db;

    try {
      await db.insert('users', {'user': u.trim(), 'pass': p.trim()});
      Get.back();
      Get.snackbar('app_name'.tr, 'success'.tr,
          backgroundColor: Colors.amber, colorText: Colors.black);
    } catch (_) {
      Get.snackbar('error'.tr, 'اسم المستخدم مستخدم مسبقاً',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> login(String u, String p) async {
    final db = await _dbHelper.db;

    final res = await db.query(
      'users',
      where: 'user = ? AND pass = ?',
      whereArgs: [u.trim(), p.trim()],
      limit: 1,
    );

    if (res.isNotEmpty) {
      userName.value = u.trim();
      await fetchCars();
      Get.offAll(() => const HomeScreen());
    } else {
      Get.snackbar('error'.tr, 'check_data'.tr,
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // ========== Cars ==========
  Future<void> fetchCars() async {
    final db = await _dbHelper.db;
    cars.assignAll(await db.query('cars', orderBy: 'id DESC'));
  }

  Future<void> addCar(String model, String plate, String year) async {
    if (model.trim().isEmpty || plate.trim().isEmpty) return;

    final db = await _dbHelper.db;
    await db.insert('cars', {
      'model': model.trim(),
      'plate': plate.trim(),
      'year': year.trim(),
    });

    await fetchCars();
    Get.back();
  }

  Future<void> deleteCar(int id) async {
    final db = await _dbHelper.db;
    await db.delete('cars', where: 'id = ?', whereArgs: [id]);
    await fetchCars();
  }
}