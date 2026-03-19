import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CheckoutBillSection extends StatelessWidget {
  const CheckoutBillSection({super.key});

  @override
  Widget build(BuildContext context) {

    final cart = context.watch<CartProvider>();

    final subtotal = cart.totalPrice;
    final delivery = 40;
    final platform = 5;

    final total = subtotal + delivery + platform;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [

          _row("Subtotal", subtotal),
          _row("Delivery Fee", delivery),
          _row("Platform Fee", platform),

          const Divider(),

          _row("Total", total, bold: true),
        ],
      ),
    );
  }

  Widget _row(String title, num value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Text(title),

          Text(
            "₹$value",
            style: TextStyle(
              fontWeight:
                  bold ? FontWeight.bold : FontWeight.normal,
            ),
          )
        ],
      ),
    );
  }
}