import 'package:flutter/material.dart';
import '../models/address_model.dart';

class AddressProvider extends ChangeNotifier {

  AddressModel? _selectedAddress;

  AddressModel? get selectedAddress => _selectedAddress;

  void setAddress(AddressModel address) {
    _selectedAddress = address;
    notifyListeners();
  }

  /// CLEAR ADDRESS WHEN USER LOGS OUT / NEW LOGIN
  void clearAddress() {
    _selectedAddress = null;
    notifyListeners();
  }
}