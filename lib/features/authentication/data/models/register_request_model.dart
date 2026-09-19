class RegisterRequestModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String storeName;
  final String city;
  final String? address;
  final String? description;
  final bool hasDelivery;

  const RegisterRequestModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.storeName,
    required this.city,
    this.address,
    this.description,
    this.hasDelivery = false,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'store_name': storeName,
        'city': city,
        'address': address,
        'description': description,
        'has_delivery': hasDelivery,
      };
}
