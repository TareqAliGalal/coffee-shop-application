import 'package:flutter/material.dart';
import 'package:coffee_shop_app/core/database/drink_dao.dart';

class AddDrinkPage extends StatefulWidget {
  const AddDrinkPage({super.key});

  @override
  State<AddDrinkPage> createState() => _AddDrinkPageState();
}

class _AddDrinkPageState extends State<AddDrinkPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();

  String category = "Hot";

  final dao = DrinkDao();

  void saveDrink() async {
    if (_formKey.currentState!.validate()) {
      await dao.insertDrink({
        "name": nameController.text,
        "price": double.parse(priceController.text),
        "category": category,
        "image": imageController.text,
      });

      Navigator.pop(context, true); // يرجع للـ Home ويحدث القائمة
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Add Drink ☕"),
        backgroundColor: Colors.black,
      ),
      // الحل هنا: أضفنا SingleChildScrollView
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // 🧾 NAME
                TextFormField(
                  controller: nameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputStyle("Drink Name"),
                  validator: (value) => value!.isEmpty ? "Enter name" : null,
                ),

                const SizedBox(height: 15),

                // 💰 PRICE
                TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputStyle("Price"),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Enter price";
                    if (double.tryParse(value) == null) return "Enter valid number";
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                // 🖼 IMAGE
                TextFormField(
                  controller: imageController,
                  style: const TextStyle(color: Colors.white),
                  decoration: inputStyle("Image URL"),
                  validator: (value) => value!.isEmpty ? "Enter image link" : null,
                ),

                const SizedBox(height: 15),

                // 📂 CATEGORY
                DropdownButtonFormField(
                  value: category,
                  dropdownColor: Colors.grey[900],
                  style: const TextStyle(color: Colors.white),
                  items: const [
                    DropdownMenuItem(value: "Hot", child: Text("Hot")),
                    DropdownMenuItem(value: "Cold", child: Text("Cold")),
                    DropdownMenuItem(value: "Cake", child: Text("Cake")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      category = value!;
                    });
                  },
                  decoration: inputStyle("Category"),
                ),

                const SizedBox(height: 30),

                // 🔥 SAVE BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: saveDrink,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text("Save Drink", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: Colors.grey[900],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}