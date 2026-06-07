import 'package:flutter/material.dart';
import 'package:coffee_shop_app/features/drinks/domain/entities/drink.dart';
import 'package:coffee_shop_app/features/drinks/domain/usecases/cart_service.dart';
import 'package:coffee_shop_app/features/cart/presentation/pages/cart_page.dart';
import 'package:coffee_shop_app/features/drinks/data/repositories/drink_repository.dart';

import 'add_drink_page.dart';
import 'edit_drink_page.dart';
import 'drink_details_page.dart';
import 'statistics_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = "All";
  final repository = DrinkRepository();

  List<Map<String, dynamic>> drinks = [];

  final List<Map<String, dynamic>> defaultDrinks = [
    {
      "id": 1,
      "name": "Espresso",
      "desc": "Strong coffee shot",
      "price": 2.5,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500",
    },
    {
      "id": 2,
      "name": "Americano",
      "desc": "Smooth black coffee",
      "price": 3.0,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=500",
    },
    {
      "id": 3,
      "name": "Cappuccino",
      "desc": "Milk foam coffee",
      "price": 4.5,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500",
    },
    {
      "id": 4,
      "name": "Latte",
      "desc": "Creamy milk coffee",
      "price": 4.0,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500",
    },
    {
      "id": 5,
      "name": "Mocha",
      "desc": "Chocolate coffee",
      "price": 4.8,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500",
    },
    {
      "id": 6,
      "name": "Flat White",
      "desc": "Smooth milk coffee",
      "price": 4.2,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1507133750040-4a8f57021571?w=500",
    },
    {
      "id": 7,
      "name": "Macchiato",
      "desc": "Espresso with foam",
      "price": 3.8,
      "category": "Hot",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500",
    },
    {
      "id": 8,
      "name": "Iced Coffee",
      "desc": "Cold refreshing coffee",
      "price": 3.5,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1498804103079-a6351b050096?w=500",
    },
    {
      "id": 9,
      "name": "Iced Latte",
      "desc": "Cold milk coffee",
      "price": 4.0,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500",
    },
    {
      "id": 10,
      "name": "Cold Brew",
      "desc": "Slow brewed cold coffee",
      "price": 4.3,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1498804103079-a6351b050096?w=500",
    },
    {
      "id": 11,
      "name": "Iced Mocha",
      "desc": "Chocolate iced coffee",
      "price": 4.7,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=500",
    },
    {
      "id": 12,
      "name": "Vanilla Cold Brew",
      "desc": "Sweet cold coffee",
      "price": 4.9,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1498804103079-a6351b050096?w=500",
    },
    {
      "id": 13,
      "name": "Caramel Latte",
      "desc": "Sweet caramel coffee",
      "price": 5.0,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500",
    },
    {
      "id": 14,
      "name": "Iced Americano",
      "desc": "Cold black coffee",
      "price": 3.2,
      "category": "Cold",
      "image":
          "https://images.unsplash.com/photo-1521302080334-4bebac2763a6?w=500",
    },
    {
      "id": 15,
      "name": "Chocolate Cake",
      "desc": "Rich chocolate cake",
      "price": 3.5,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=500",
    },
    {
      "id": 16,
      "name": "Cheesecake",
      "desc": "Creamy cake",
      "price": 4.0,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1533134242443-d4fd215305ad?w=500",
    },
    {
      "id": 17,
      "name": "Strawberry Cake",
      "desc": "Fresh strawberry cake",
      "price": 4.5,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1464305795204-6f5bbfc7fb81?w=500",
    },
    {
      "id": 18,
      "name": "Red Velvet",
      "desc": "Classic velvet cake",
      "price": 4.8,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1542826438-bd32f43d626f?w=500",
    },
    {
      "id": 19,
      "name": "Carrot Cake",
      "desc": "Soft carrot cake",
      "price": 3.9,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?w=500",
    },
    {
      "id": 20,
      "name": "Cupcake",
      "desc": "Sweet mini cake",
      "price": 2.5,
      "category": "Cake",
      "image":
          "https://images.unsplash.com/photo-1519869325930-281384150729?w=500",
    },
  ];

  @override
  void initState() {
    super.initState();
    loadDrinks();
  }

  Future<void> loadDrinks() async {
    final data = await repository.getDrinks();

    final defaultItems = defaultDrinks.map((item) {
      return {...item, "isDefault": true};
    }).toList();

    final databaseItems = data.map((item) {
      return {...item, "isDefault": false};
    }).toList();

    setState(() {
      drinks = [...defaultItems, ...databaseItems];
    });
  }

  // ─── حذف أي مشروب (أصلي أو مضاف) ───────────────────────────────────────
  void _deleteDrink(Map<String, dynamic> item) async {
    final bool isDefault = item["isDefault"] == true;

    if (isDefault) {
      // المشروبات الأصلية تُحذف فقط من القائمة المحلية
      setState(() {
        defaultDrinks.removeWhere((d) => d["id"] == item["id"]);
        drinks.removeWhere(
          (d) => d["id"] == item["id"] && d["isDefault"] == true,
        );
      });
    } else {
      // المشروبات المضافة تُحذف من قاعدة البيانات
      await repository.deleteDrink(item["id"]);
      loadDrinks();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item["name"]} deleted 🗑️"),
        backgroundColor: Colors.red,
      ),
    );
  }

  // ─── رسالة تأكيد الحذف ───────────────────────────────────────────────────
  void _confirmDelete(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          "Delete Drink",
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          "Are you sure you want to delete \"${item["name"]}\"?",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _deleteDrink(item);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredDrinks = drinks.where((d) {
      return selectedCategory == "All" || d["category"] == selectedCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Coffee Menu ☕",
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddDrinkPage()),
              );

              if (result == true) {
                loadDrinks();
              }
            },
          ),

          IconButton(
            icon: const Icon(Icons.bar_chart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StatisticsPage()),
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              children: [
                "All",
                "Hot",
                "Cold",
                "Cake",
              ].map((c) => categoryButton(c)).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredDrinks.length,
              itemBuilder: (context, index) {
                final item = filteredDrinks[index];
                return drinkTile(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget categoryButton(String title) {
    final isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.grey[900],
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget drinkTile(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DrinkDetailsPage(item: item)),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item["image"],
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey,
                    child: const Icon(Icons.broken_image),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DrinkDetailsPage(item: item),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["name"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    item["desc"] ?? "",
                    style: TextStyle(color: Colors.grey[400], fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${item["price"]}",
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Row(
            children: [
              // ── زر التعديل — يشتغل لكل المشروبات ──
              IconButton(
                icon: const Icon(
                  Icons.edit,
                  color: Colors.lightBlueAccent,
                  size: 22,
                ),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditDrinkPage(drink: item),
                    ),
                  );

                  if (result == true) {
                    loadDrinks();
                  }
                },
              ),

              // ── زر الحذف — يشتغل لكل المشروبات مع رسالة تأكيد ──
              IconButton(
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                  size: 22,
                ),
                onPressed: () => _confirmDelete(item),
              ),

              // ── زر الإضافة للسلة ──
              IconButton(
                icon: const Icon(
                  Icons.add_circle,
                  color: Colors.orange,
                  size: 28,
                ),
                onPressed: () {
                  final drink = Drink(
                    id: item["id"] ?? 0,
                    name: item["name"],
                    price: (item["price"] as num).toDouble(),
                    image: item["image"],
                    category: item["category"],
                    emoji: "☕",
                  );

                  CartService.addToCart(drink);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${item["name"]} added to cart 🛒")),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
