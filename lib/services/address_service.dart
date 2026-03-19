import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/address_model.dart';

class AddressService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addAddress(
    String userId,
    AddressModel address,
  ) async {

    await firestore
        .collection("users")
        .doc(userId)
        .collection("addresses")
        .add(address.toMap());
  }

  Stream<List<AddressModel>> getAddresses(String userId) {

    return firestore
        .collection("users")
        .doc(userId)
        .collection("addresses")
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return AddressModel.fromMap(
          doc.id,
          doc.data(),
        );

      }).toList();

    });
  }

  Future<void> deleteAddress(
    String userId,
    String addressId,
  ) async {

    await firestore
        .collection("users")
        .doc(userId)
        .collection("addresses")
        .doc(addressId)
        .delete();
  }
}