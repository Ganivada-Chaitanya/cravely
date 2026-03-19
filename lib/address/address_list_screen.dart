import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/address_model.dart';
import '../services/address_service.dart';
import '../providers/address_provider.dart';
import 'add_address_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddressListScreen extends StatefulWidget {
  const AddressListScreen({super.key});

  @override
  State<AddressListScreen> createState() => _AddressListScreenState();
}

class _AddressListScreenState extends State<AddressListScreen> {

  final AddressService service = AddressService();

  String userId = FirebaseAuth.instance.currentUser?.uid ?? "";

  String? selectedId;

  /// GET CURRENT LOCATION
  Future<void> getCurrentLocation() async {

    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    /// Convert GPS → Address
    List<Placemark> placemarks =
        await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    Placemark place = placemarks.first;

  AddressModel address = AddressModel(
  id: "",
  name: "Current Location",
  phone: "",
  house: place.street ?? "",
  area: place.subLocality ?? "",
  city: place.locality ?? "",
  pincode: place.postalCode ?? "",
  type: "Current Location",
);

    /// Save to Firestore
    final doc = await FirebaseFirestore.instance
    .collection("users")
    .doc(userId)
    .collection("addresses")
    .add(address.toMap());

await FirebaseFirestore.instance
    .collection("users")
    .doc(userId)
    .set(
      {"selectedAddressId": doc.id},
      SetOptions(merge: true),
    );

    /// Update selected address in Provider
    Provider.of<AddressProvider>(
      context,
      listen: false,
    ).setAddress(address);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Select Delivery Address"),
      ),

      body: Column(
        children: [

          /// CURRENT LOCATION BUTTON
          ListTile(
            leading: const Icon(
              Icons.my_location,
              color: Colors.orange,
            ),
            title: const Text(
              "Use Current Location",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              "Detect automatically using GPS",
            ),
            onTap: getCurrentLocation,
          ),

          const Divider(),

          /// SAVED ADDRESSES
          Expanded(
            child: StreamBuilder<List<AddressModel>>(

              stream: service.getAddresses(userId),

              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final addresses = snapshot.data!;

                if (addresses.isEmpty) {
                  return const Center(
                    child: Text("No saved addresses"),
                  );
                }

                return ListView.builder(

                  itemCount: addresses.length,

                  itemBuilder: (context, index) {

                    final address = addresses[index];

                    bool isSelected =
                        selectedId == address.id;

                    return Card(

                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),

                      color: isSelected
                          ? Colors.orange[50]
                          : Colors.white,

                      child: ListTile(

                        leading: const Icon(
                          Icons.location_on,
                          color: Colors.orange,
                        ),

                        title: Text(
                          address.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Text(
                          "${address.house}, ${address.area}, ${address.city}",
                        ),

                        trailing: IconButton(

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          onPressed: () async {

                            await service.deleteAddress(
                              userId,
                              address.id,
                            );

                          },

                        ),

                        onTap: () async {

  setState(() {
    selectedId = address.id;
  });

  /// Update provider
  Provider.of<AddressProvider>(
    context,
    listen: false,
  ).setAddress(address);

  /// Save selected address for this user
  await FirebaseFirestore.instance
      .collection("users")
      .doc(userId)
      .set(
        {"selectedAddressId": address.id},
        SetOptions(merge: true),
      );

  Navigator.pop(context);

},

                      ),
                    );
                  },
                );
              },
            ),
          ),

        ],
      ),

      floatingActionButton: FloatingActionButton.extended(

        backgroundColor: Colors.orange,

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddAddressScreen(),
            ),
          );

        },

        icon: const Icon(Icons.add),
        label: const Text("Add Address"),
      ),
    );
  }
}