class AddressModel {

  final String id;
  final String name;
  final String phone;
  final String house;
  final String area;
  final String city;
  final String pincode;
  final String type;

  AddressModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.house,
    required this.area,
    required this.city,
    required this.pincode,
    required this.type,
  });

  Map<String, dynamic> toMap() {

    return {
      "name": name,
      "phone": phone,
      "house": house,
      "area": area,
      "city": city,
      "pincode": pincode,
      "type": type,
    };
  }

  factory AddressModel.fromMap(
    String id,
    Map<String, dynamic> data,
  ) {

    return AddressModel(
      id: id,
      name: data["name"] ?? "",
      phone: data["phone"] ?? "",
      house: data["house"] ?? "",
      area: data["area"] ?? "",
      city: data["city"] ?? "",
      pincode: data["pincode"] ?? "",
      type: data["type"] ?? "Home",
    );
  }
}