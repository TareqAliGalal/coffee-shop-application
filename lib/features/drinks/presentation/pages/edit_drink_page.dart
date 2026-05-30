import 'package:flutter/material.dart';
import 'package:coffee_shop_app/core/database/drink_dao.dart';

class EditDrinkPage extends StatefulWidget {
  final Map<String, dynamic> drink;

  const EditDrinkPage({super.key, required this.drink});

  @override
  State<EditDrinkPage> createState() => _EditDrinkPageState();
}

class _EditDrinkPageState extends State<EditDrinkPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController imageController;

  late String category;

  final dao = DrinkDao();

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.drink["name"]);

    priceController = TextEditingController(
      text: widget.drink["price"].toString(),
    );

    imageController = TextEditingController(text: widget.drink["image"]);

    category = widget.drink["category"];
  }

  Future<void> updateDrink() async {
    if (_formKey.currentState!.validate()) {
      await dao.updateDrink(widget.drink["id"], {
        "name": nameController.text,
        "price": double.parse(priceController.text),
        "category": category,
        "image": imageController.text,
      });

      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Edit Drink ✏️"),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: inputStyle("Drink Name"),
                validator: (value) => value!.isEmpty ? "Enter name" : null,
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: inputStyle("Price"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter price";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: imageController,
                style: const TextStyle(color: Colors.white),
                decoration: inputStyle("Image URL"),
                validator: (value) => value!.isEmpty ? "Enter image" : null,
              ),

              const SizedBox(height: 15),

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

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: updateDrink,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    "Update Drink",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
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
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
