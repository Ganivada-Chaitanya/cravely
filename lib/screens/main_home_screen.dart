import 'package:flutter/material.dart';
import 'reels_feed_screen.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'package:provider/provider.dart';
import '../providers/address_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/address_model.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {

  int currentIndex = 0;

  final screens = [
    const ReelsFeedScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];
  @override
@override
void initState() {
  super.initState();

  Future.microtask(() {
    loadDefaultAddress();
  });
}

Future<void> loadDefaultAddress() async {

  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return;

  final userDoc = await FirebaseFirestore.instance
      .collection("users")
      .doc(user.uid)
      .get();

  final selectedId = userDoc.data()?["selectedAddressId"];

  if (selectedId == null) return;

  final addressDoc = await FirebaseFirestore.instance
      .collection("users")
      .doc(user.uid)
      .collection("addresses")
      .doc(selectedId)
      .get();

  if (!addressDoc.exists) return;

  final address = AddressModel.fromMap(
    addressDoc.id,
    addressDoc.data()!,
  );

  Provider.of<AddressProvider>(
    context,
    listen: false,
  ).setAddress(address);
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Column(
        children: [

      
        

          /// MAIN CONTENT
          Expanded(
            child: screens[currentIndex],
          ),

        ],
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,
        selectedItemColor: Colors.orange,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [

          const BottomNavigationBarItem(
            icon: Icon(Icons.play_arrow),
            label: "Reels",
          ),

          BottomNavigationBarItem(

            icon: Consumer<CartProvider>(
              builder: (context, cart, child) => Stack(
                children: [

                  const Icon(Icons.shopping_cart),

                  if (cart.itemCount > 0)
                    Positioned(
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          cart.itemCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),

                ],
              ),
            ),

            label: "Cart",
          ),

          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],
      ),

    );
  }
}