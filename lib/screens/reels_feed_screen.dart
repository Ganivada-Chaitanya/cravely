import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../models/food_model.dart';
import '../providers/cart_provider.dart';
import '../widgets/reel_video_player.dart';

class ReelsFeedScreen extends StatelessWidget {
  const ReelsFeedScreen({super.key});

  void addToCart(BuildContext context, FoodModel food) {

    final cart = context.read<CartProvider>();

    bool added = cart.addItem(food);

    if (added) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${food.name} added to cart"),
          duration: const Duration(seconds: 1),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Item already in cart"),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('foods').snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No Food Reels Available",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final foods = snapshot.data!.docs
              .map((doc) => FoodModel.fromMap(
                    doc.id,
                    doc.data() as Map<String, dynamic>,
                  ))
              .toList();

          return PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: foods.length,

            itemBuilder: (context, index) {

              final food = foods[index];

              return Stack(
                fit: StackFit.expand,
                children: [

                  /// VIDEO PLAYER
                  ReelVideoPlayer(
                    videoUrl: food.video,
                  ),

                  /// GRADIENT
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                        colors: [
                          Colors.black,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  /// RIGHT SIDE ACTIONS
                  Positioned(
                    right: 12,
                    bottom: 120,
                    child: Column(
                      children: [

                        /// LIKE
                        const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 35,
                        ),

                        const SizedBox(height: 25),

                        /// ADD TO CART
                        GestureDetector(
                          onTap: () => addToCart(context, food),

                          child: const Icon(
                            Icons.shopping_cart,
                            color: Colors.white,
                            size: 35,
                          ),
                        ),

                        const SizedBox(height: 25),

                        /// SHARE
                        const Icon(
                          Icons.share,
                          color: Colors.white,
                          size: 35,
                        ),
                      ],
                    ),
                  ),

                  /// FOOD INFO
                  Positioned(
                    left: 15,
                    bottom: 40,
                    right: 80,

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          food.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          food.description,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [

                            Text(
                              "₹${food.price}",
                              style: const TextStyle(
                                color: Colors.orange,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(width: 15),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                              ),

                              onPressed: () =>
                                  addToCart(context, food),

                              child: const Text("Order Now"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}