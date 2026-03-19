import 'package:flutter/material.dart';

import '../widgets/checkout_address_section.dart';
import '../widgets/checkout_instruction_section.dart';
import '../widgets/checkout_order_summary.dart';
import '../widgets/checkout_bill_section.dart';
import '../widgets/checkout_payment_section.dart';

import '../models/order_model.dart';
import '../services/order_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {

  bool loading = false;

  /// TEMP DATA (replace later with real cart data)
  double cartTotal = 320;

  List cartItems = [
    {"name": "Burger", "qty": 2, "price": 120},
    {"name": "Fries", "qty": 1, "price": 80},
  ];

  String address = "Hyderabad";

  Future<void> placeOrder() async {

    setState(() {
      loading = true;
    });

    final order = OrderModel(
      userId: "testUser",
      restaurantId: "restaurant1",
      address: address,
      totalPrice: cartTotal,
      items: cartItems,
    );

    await OrderService().placeOrder(order);

    setState(() {
      loading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Order Placed Successfully"),
      ),
    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Checkout"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: const [

            CheckoutAddressSection(),

            CheckoutInstructionSection(),

            CheckoutOrderSummary(),

            CheckoutBillSection(),

            CheckoutPaymentSection(),

          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),

        child: SizedBox(
          width: double.infinity,

          child: ElevatedButton(

            onPressed: loading ? null : placeOrder,

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
            ),

            child: loading
                ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                : const Text(
                    "Place Order",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

          ),
        ),
      ),
    );
  }
}