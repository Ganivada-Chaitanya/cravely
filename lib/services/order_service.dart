import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';

class OrderService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> placeOrder(OrderModel order) async {

    await firestore
        .collection("orders")
        .add(order.toMap());

  }

}