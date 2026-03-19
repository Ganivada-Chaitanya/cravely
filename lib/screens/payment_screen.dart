import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../providers/cart_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {

  String paymentMethod = "Cash on Delivery";

  Future<void> placeOrder(Map data) async {

    final cart = context.read<CartProvider>();
    final user = FirebaseAuth.instance.currentUser;

    List items = cart.items.values.map((item) {

      return {
        "foodId": item.food.id,
        "name": item.food.name,
        "price": item.food.price,
        "quantity": item.quantity
      };

    }).toList();

    await FirebaseFirestore.instance.collection("orders").add({

      "userId": user!.uid,
      "address": data["address"],
      "phone": data["phone"],
      "paymentMethod": paymentMethod,
      "items": items,
      "totalPrice": cart.totalPrice,
      "status": "placed",
      "createdAt": Timestamp.now()

    });

    cart.clearCart();

    Navigator.pushNamedAndRemoveUntil(
        context, "/orderSuccess", (route) => false);
  }

  @override
  Widget build(BuildContext context) {

    final data =
        ModalRoute.of(context)!.settings.arguments as Map;

    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            const Text(
              "Select Payment Method",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            RadioListTile(
              value: "Cash on Delivery",
              groupValue: paymentMethod,
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
              title: const Text("Cash on Delivery"),
            ),

            RadioListTile(
              value: "UPI",
              groupValue: paymentMethod,
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
              title: const Text("UPI Payment"),
            ),

            const SizedBox(height: 20),

            Text(
              "Total: ₹${cart.totalPrice}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  placeOrder(data);
                },
                child: const Text("Place Order"),
              ),
            )
          ],
        ),
      ),
    );
  }
}