import 'package:flutter/material.dart';
import 'package:coffee_shop_app/features/drinks/domain/usecases/cart_service.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = CartService.orders;

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text("Orders 📦"),
      ),

      body: orders.isEmpty
          ? const Center(
              child: Text(
                "No orders yet 📭",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,

              itemBuilder: (context, index) {
                final order = orders[index];

                double total = 0;

                for (var item in order) {
                  total += item.drink.price * item.quantity;
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Order #${index + 1}",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...order.map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                "${item.drink.name} x${item.quantity}",
                                style: const TextStyle(color: Colors.white),
                              ),

                              Text(
                                "\$${(item.drink.price * item.quantity).toStringAsFixed(2)}",
                                style: const TextStyle(color: Colors.orange),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Divider(color: Colors.white24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          const Text(
                            "Total",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "\$${total.toStringAsFixed(2)}",
                            style: const TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
