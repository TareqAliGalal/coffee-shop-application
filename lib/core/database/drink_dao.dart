import 'package:coffee_shop_app/core/database/database.dart';

class DrinkDao {
  // ➕ إضافة مشروب
  Future<int> insertDrink(Map<String, dynamic> drink) async {
    final db = await AppDatabase.instance.database;

    return await db.insert('drinks', drink);
  }

  // 📋 جلب كل المشروبات
  Future<List<Map<String, dynamic>>> getAllDrinks() async {
    final db = await AppDatabase.instance.database;

    return await db.query('drinks');
  }

  // 🗑️ حذف مشروب
  Future<int> deleteDrink(int id) async {
    final db = await AppDatabase.instance.database;

    return await db.delete(
      'drinks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ✏️ تعديل مشروب
  Future<int> updateDrink(int id, Map<String, dynamic> drink) async {
    final db = await AppDatabase.instance.database;

    return await db.update(
      'drinks',
      drink,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // 🔍 جلب مشروب واحد (اختياري مفيد)
  Future<Map<String, dynamic>?> getDrinkById(int id) async {
    final db = await AppDatabase.instance.database;

    final result = await db.query(
      'drinks',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
}