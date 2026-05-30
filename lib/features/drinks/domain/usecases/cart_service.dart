import 'package:coffee_shop_app/features/drinks/domain/entities/drink.dart';
import 'package:coffee_shop_app/features/drinks/domain/entities/cart_item.dart';

class CartService {
  // 🛒 السلة الحالية
  static final List<CartItem> _items = [];

  // 📦 الطلبات السابقة
  static final List<List<CartItem>> _orders = [];

  // getter للسلة
  static List<CartItem> get items => _items;

  // getter للطلبات
  static List<List<CartItem>> get orders => _orders;

  // ➕ إضافة للسلة
  static void addToCart(Drink drink) {
    final index = _items.indexWhere((item) => item.drink.id == drink.id);

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(drink: drink, quantity: 1));
    }
  }

  // ➕ زيادة الكمية
  static void increase(int id) {
    final index = _items.indexWhere((e) => e.drink.id == id);

    if (index != -1) {
      _items[index].quantity++;
    }
  }

  // ➖ تقليل الكمية
  static void decrease(int id) {
    final index = _items.indexWhere((e) => e.drink.id == id);

    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  // 🗑️ حذف منتج
  static void remove(int id) {
    _items.removeWhere((e) => e.drink.id == id);
  }

  // 💰 المجموع
  static double get totalPrice {
    return _items.fold(
      0.0,
      (sum, item) => sum + item.drink.price * item.quantity,
    );
  }

  // ✅ حفظ الطلب بعد الدفع
  static void checkout() {
    if (_items.isNotEmpty) {
      _orders.add(List.from(_items));

      clear();
    }
  }

  // 🧹 تنظيف السلة
  static void clear() {
    _items.clear();
  }
}
