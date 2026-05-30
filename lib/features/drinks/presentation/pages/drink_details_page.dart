import 'package:flutter/material.dart';
import 'package:coffee_shop_app/features/drinks/domain/entities/drink.dart';
import 'package:coffee_shop_app/features/drinks/domain/usecases/cart_service.dart';

class DrinkDetailsPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const DrinkDetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(item["name"]),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                item["image"],
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 260,
                    color: Colors.grey[800],
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.white,
                      size: 60,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Text(
              item["name"],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              item["desc"] ?? "No description",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[400], fontSize: 16),
            ),

            const SizedBox(height: 15),

            Text(
              "Category: ${item["category"]}",
              style: const TextStyle(color: Colors.orange, fontSize: 16),
            ),

            const SizedBox(height: 10),

            Text(
              "\$${item["price"]}",
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                ),
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  "Add to Cart",
                  style: TextStyle(fontWeight: FontWeight.bold),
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
            ),
          ],
        ),
      ),
    );
  }
}
