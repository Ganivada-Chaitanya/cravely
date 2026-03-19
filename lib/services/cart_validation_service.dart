import 'package:cloud_firestore/cloud_firestore.dart';

class CartValidationService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// Helper: find a key in Firestore data ignoring spaces/case
  String? _findKey(Map<String, dynamic> data, String keyName) {
    try {
      return data.keys.firstWhere(
        (k) => k.trim().toLowerCase() == keyName.toLowerCase(),
        orElse: () => "",
      ).isEmpty
          ? null
          : data.keys.firstWhere(
              (k) => k.trim().toLowerCase() == keyName.toLowerCase(),
            );
    } catch (_) {
      return null;
    }
  }

  /// Check if restaurant is open
  Future<bool> checkRestaurantOpen(String restaurantId) async {
    try {
      final docRef = firestore.collection("restaurants").doc(restaurantId);
      final doc = await docRef.get();

      if (!doc.exists) {
        print("❌ Restaurant document not found: '$restaurantId'");
        return false;
      }

      final data = doc.data();
      if (data == null) {
        print("❌ Restaurant '$restaurantId' has no data");
        return false;
      }

      final key = _findKey(data, "isOpen");
      if (key == null) {
        print("❌ 'isOpen' field missing in restaurant '$restaurantId'");
        return false;
      }

      final value = data[key];
      final isOpen = value is bool
          ? value
          : value.toString().toLowerCase() == "true";

      print("✅ Restaurant '$restaurantId' found. isOpen = $isOpen");
      return isOpen;
    } catch (e) {
      print("❌ Error checking restaurant: $e");
      return false;
    }
  }

  /// Check if a food item is available
  Future<bool> checkItemAvailable(String itemId) async {
    try {
      final docRef = firestore.collection("foods").doc(itemId);
      final doc = await docRef.get();

      if (!doc.exists) {
        print("❌ Food document not found: '$itemId'");
        return false;
      }

      final data = doc.data();
      if (data == null) {
        print("❌ Food '$itemId' has no data");
        return false;
      }

      final key = _findKey(data, "isAvailable");
      if (key == null) {
        print("❌ 'isAvailable' field missing in food '$itemId'");
        return false;
      }

      final value = data[key];
      final available = value is bool
          ? value
          : value.toString().toLowerCase() == "true";

      print("✅ Food '$itemId' found. isAvailable = $available");
      return available;
    } catch (e) {
      print("❌ Error checking food item: $e");
      return false;
    }
  }

  /// Validate cart before checkout
  Future<bool> validateCart(
    String restaurantId,
    List<String> itemIds,
  ) async {
    try {
      // 1️⃣ Check restaurant
      bool isRestaurantOpen = await checkRestaurantOpen(restaurantId);
      if (!isRestaurantOpen) {
        print("⚠️ Restaurant '$restaurantId' is closed or not found");
        return false;
      }

      // 2️⃣ Check all items
      for (var id in itemIds) {
        bool available = await checkItemAvailable(id);
        if (!available) {
          print("⚠️ Item not available: '$id'");
          return false;
        }
      }

      // 3️⃣ All good
      print("✅ Cart validated successfully");
      return true;
    } catch (e) {
      print("❌ Cart validation error: $e");
      return false;
    }
  }
}