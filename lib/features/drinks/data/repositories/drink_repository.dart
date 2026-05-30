import 'package:coffee_shop_app/core/database/drink_dao.dart';

class DrinkRepository {
  final DrinkDao dao = DrinkDao();

  Future<List<Map<String, dynamic>>> getDrinks() async {
    return await dao.getAllDrinks();
  }

  Future<Map<String, dynamic>?> getDrinkById(int id) async {
    return await dao.getDrinkById(id);
  }

  Future<void> addDrink(Map<String, dynamic> drink) async {
    await dao.insertDrink(drink);
  }

  Future<void> updateDrink(int id, Map<String, dynamic> drink) async {
    await dao.updateDrink(id, drink);
  }

  Future<void> deleteDrink(int id) async {
    await dao.deleteDrink(id);
  }
}
