/// Domain entity representing the vendor's own store.
class StoreEntity {
  final String id;
  final String storeName;
  final String ownerName;
  final String phone;
  final String email;
  final String city;
  final String? address;
  final String? description;
  final String? logoUrl;
  final bool hasDelivery;
  final double? deliveryFee;
  final bool isOpen;
  final double? rating;
  final int? productsCount;

  const StoreEntity({
    required this.id,
    required this.storeName,
    required this.ownerName,
    required this.phone,
    required this.email,
    required this.city,
    this.address,
    this.description,
    this.logoUrl,
    this.hasDelivery = false,
    this.deliveryFee,
    this.isOpen = true,
    this.rating,
    this.productsCount,
  });
}
