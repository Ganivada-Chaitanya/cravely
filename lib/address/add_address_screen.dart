import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/address_model.dart';
import '../services/address_service.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final houseController = TextEditingController();
  final areaController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();

  String addressType = "Home";

  final AddressService service = AddressService();

  Future<void> saveAddress() async {

    if (!_formKey.currentState!.validate()) return;

    final userId = FirebaseAuth.instance.currentUser?.uid ?? "";

 AddressModel address = AddressModel(
  id: "",
  name: nameController.text.trim(),
  phone: phoneController.text.trim(),
  house: houseController.text.trim(),
  area: areaController.text.trim(),
  city: cityController.text.trim(),
  pincode: pincodeController.text.trim(),
  type: addressType,
);

    await service.addAddress(userId, address);

    Navigator.pop(context);
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType type = TextInputType.text,
    required String error,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(

        controller: controller,
        keyboardType: type,

        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return error;
          }
          return null;
        },

      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Address"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: ListView(

            children: [

              buildTextField(
                label: "Full Name *",
                controller: nameController,
                error: "Enter your name",
              ),

              /// PHONE
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  labelText: "Phone Number *",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.length != 10) {
                    return "Enter valid 10-digit phone number";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              buildTextField(
                label: "House / Flat / Floor *",
                controller: houseController,
                error: "Enter house or flat number",
              ),

              buildTextField(
                label: "Area / Street *",
                controller: areaController,
                error: "Enter area or street",
              ),

              buildTextField(
                label: "City *",
                controller: cityController,
                error: "Enter city",
              ),

              /// PINCODE
              TextFormField(
                controller: pincodeController,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: "Pincode *",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.length != 6) {
                    return "Enter valid pincode";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),

              const Text(
                "Label this address as",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [

                  ChoiceChip(
                    label: const Text("Home"),
                    selected: addressType == "Home",
                    onSelected: (v) {
                      setState(() {
                        addressType = "Home";
                      });
                    },
                  ),

                  const SizedBox(width: 10),

                  ChoiceChip(
                    label: const Text("Work"),
                    selected: addressType == "Work",
                    onSelected: (v) {
                      setState(() {
                        addressType = "Work";
                      });
                    },
                  ),

                  const SizedBox(width: 10),

                  ChoiceChip(
                    label: const Text("Other"),
                    selected: addressType == "Other",
                    onSelected: (v) {
                      setState(() {
                        addressType = "Other";
                      });
                    },
                  ),

                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 50,

                child: ElevatedButton(

                  onPressed: saveAddress,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: const Text(
                    "Save Address",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}