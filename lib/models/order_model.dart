import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {

  final String userId;
  final String restaurantId;
  final String address;
  final double totalPrice;
  final List items;

  OrderModel({
    required this.userId,
    required this.restaurantId,
    required this.address,
    required this.totalPrice,
    required this.items,
  });

  Map<String, dynamic> toMap() {

    return {
      "userId": userId,
      "restaurantId": restaurantId,
      "address": address,
      "totalPrice": totalPrice,
      "items": items,
      "status": "placed",
      "createdAt": FieldValue.serverTimestamp(),
    };

  }

}