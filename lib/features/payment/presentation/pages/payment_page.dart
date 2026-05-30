import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:coffee_shop_app/features/drinks/domain/usecases/cart_service.dart';
import 'package:coffee_shop_app/features/drinks/presentation/pages/home_page.dart';

class PaymentForm extends StatefulWidget {
  const PaymentForm({super.key});

  @override
  State<PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends State<PaymentForm> {
  final cardController = TextEditingController();
  final nameController = TextEditingController();
  final cvcController = TextEditingController();

  @override
  void dispose() {
    cardController.dispose();
    nameController.dispose();
    cvcController.dispose();
    super.dispose();
  }

  void payNow() {
    if (cardController.text.length != 16) {
      showMessage("Card number must be 16 digits");
      return;
    }

    if (nameController.text.trim().isEmpty) {
      showMessage("Card holder name is required");
      return;
    }

    if (cvcController.text.length != 3) {
      showMessage("CVC must be 3 digits");
      return;
    }

    // ✅ حفظ الطلب
    CartService.checkout();

    showDialog(
      context: context,
      barrierDismissible: false,

      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],

          title: const Text(
            "Payment Successful 🎉",
            style: TextStyle(color: Colors.white),
          ),

          content: const Text(
            "Your order has been placed successfully ☕",
            style: TextStyle(color: Colors.white70),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                  (route) => false,
                );
              },

              child: const Text("OK", style: TextStyle(color: Colors.orange)),
            ),
          ],
        );
      },
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),

      filled: true,
      fillColor: Colors.grey[900],

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade800),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardText = cardController.text.isEmpty
        ? "#### #### #### ####"
        : cardController.text.replaceAllMapped(
            RegExp(r'.{1,4}'),
            (match) => "${match.group(0)} ",
          );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          title: const Text("Payment 💳"),
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              // 💳 CARD UI
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),

                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.deepOrange],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      "VISA",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      cardText,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 2,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          nameController.text.isEmpty
                              ? "CARD HOLDER"
                              : nameController.text.toUpperCase(),

                          style: const TextStyle(color: Colors.white),
                        ),

                        Text(
                          cvcController.text.isEmpty
                              ? "CVC: ***"
                              : "CVC: ${cvcController.text}",

                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // 💳 CARD NUMBER
              TextField(
                controller: cardController,
                keyboardType: TextInputType.number,
                maxLength: 16,

                inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                onChanged: (_) => setState(() {}),

                style: const TextStyle(color: Colors.white),

                decoration: inputDecoration(
                  "Card Number",
                ).copyWith(counterText: ""),
              ),

              const SizedBox(height: 12),

              // 👤 HOLDER NAME
              TextField(
                controller: nameController,
                keyboardType: TextInputType.name,

                onChanged: (_) => setState(() {}),

                style: const TextStyle(color: Colors.white),

                decoration: inputDecoration("Card Holder Name"),
              ),

              const SizedBox(height: 12),

              // 🔒 CVC
              TextField(
                controller: cvcController,
                keyboardType: TextInputType.number,
                maxLength: 3,

                inputFormatters: [FilteringTextInputFormatter.digitsOnly],

                onChanged: (_) => setState(() {}),

                style: const TextStyle(color: Colors.white),

                decoration: inputDecoration("CVC").copyWith(counterText: ""),
              ),

              const SizedBox(height: 24),

              // 💰 PAY BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,

                  minimumSize: const Size(double.infinity, 52),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                onPressed: payNow,

                child: const Text("Pay Now"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
