import 'package:flutter/material.dart';

class CheckoutInstructionSection extends StatelessWidget {
  const CheckoutInstructionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Delivery Instructions",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          SizedBox(height: 10),

          TextField(
            decoration: InputDecoration(
              hintText: "Add instructions for delivery partner",
              border: OutlineInputBorder(),
            ),
          )
        ],
      ),
    );
  }
}