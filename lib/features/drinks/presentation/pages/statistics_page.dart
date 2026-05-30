import 'package:flutter/material.dart';
import 'package:coffee_shop_app/features/drinks/data/repositories/drink_repository.dart';
import 'package:coffee_shop_app/features/drinks/domain/usecases/cart_service.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  final repository = DrinkRepository();

  int totalDrinks = 0;
  int totalOrders = 0;
  double totalRevenue = 0;

  final int defaultDrinksCount = 20;

  @override
  void initState() {
    super.initState();
    loadStatistics();
  }

  Future<void> loadStatistics() async {
    final drinksFromDatabase = await repository.getDrinks();

    setState(() {
      totalDrinks = defaultDrinksCount + drinksFromDatabase.length;
      totalOrders = CartService.orders.length;

      totalRevenue = CartService.orders.fold(0.0, (sum, order) {
        return sum +
            order.fold(0.0, (orderSum, item) {
              return orderSum + (item.drink.price * item.quantity);
            });
      });
    });
  }

  Widget statCard(String title, String value, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 38),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: Colors.grey[400], fontSize: 15),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Statistics 📊"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            statCard("Total Drinks", totalDrinks.toString(), Icons.local_cafe),
            statCard(
              "Total Orders",
              totalOrders.toString(),
              Icons.receipt_long,
            ),
            statCard(
              "Total Revenue",
              "\$${totalRevenue.toStringAsFixed(2)}",
              Icons.attach_money,
            ),
          ],
        ),
      ),
    );
  }
}
