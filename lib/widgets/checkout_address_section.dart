import 'package:flutter/material.dart';
import '../address/address_list_screen.dart';
import '../models/address_model.dart';
import 'package:provider/provider.dart';
import '../providers/address_provider.dart';

class CheckoutAddressSection extends StatefulWidget {
  const CheckoutAddressSection({super.key});

  @override
  State<CheckoutAddressSection> createState() =>
      _CheckoutAddressSectionState();
}

class _CheckoutAddressSectionState
    extends State<CheckoutAddressSection> {

  AddressModel? selectedAddress;

  Future<void> changeAddress() async {

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddressListScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        selectedAddress = result;
      });
    }

  }

  @override
 Widget build(BuildContext context) {

  final addressProvider =
      Provider.of<AddressProvider>(context);

  final address = addressProvider.selectedAddress;

  return Container(
    padding: const EdgeInsets.all(16),

    child: Row(
      children: [

        const Icon(
          Icons.location_on,
          color: Colors.orange,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: address == null
              ? const Text("Select Delivery Address")
              : Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      address.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "${address.house}, ${address.area}, ${address.city}",
                    ),

                  ],
                ),
        ),

        TextButton(
          onPressed: () {

            Navigator.pushNamed(
              context,
              "/addressList",
            );

          },
          child: const Text("Change"),
        )

      ],
    ),
  );
 }
}