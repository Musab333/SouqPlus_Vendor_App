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
  final double deliveryFee;
  final bool isOpen;
  final double rating;
  final int productsCount;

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
    required this.hasDelivery,
    required this.deliveryFee,
    required this.isOpen,
    required this.rating,
    required this.productsCount,
  });
}

class StoreModel extends StoreEntity {
  const StoreModel({
    required super.id,
    required super.storeName,
    required super.ownerName,
    required super.phone,
    required super.email,
    required super.city,
    super.address,
    super.description,
    super.logoUrl,
    required super.hasDelivery,
    required super.deliveryFee,
    required super.isOpen,
    required super.rating,
    required super.productsCount,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? 'store_1',
      storeName: json['store_name'] as String? ?? json['name'] as String? ?? 'متجر البركة',
      ownerName: json['owner_name'] as String? ?? 'مصعب محمد',
      phone: json['phone'] as String? ?? '0501234567',
      email: json['email'] as String? ?? 'vendor@souqplus.com',
      city: json['city'] as String? ?? 'الرياض',
      address: json['address'] as String? ?? 'حي العليا - شارع الملك فهد',
      description: json['description'] as String? ?? 'متجر متكامل لبيع أحدث الأجهزة والمنتجات.',
      logoUrl: json['logo_url'] as String? ?? json['logo'] as String?,
      hasDelivery: json['has_delivery'] as bool? ?? true,
      deliveryFee: (json['delivery_fee'] as num?)?.toDouble() ?? 15.0,
      isOpen: json['is_open'] as bool? ?? true,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      productsCount: json['products_count'] as int? ?? 12,
    );
  }

  static StoreModel mock() {
    return const StoreModel(
      id: 'store_101',
      storeName: 'متجر التميز لمنتجات الجملة والقطاعي',
      ownerName: 'مصعب الشريف',
      phone: '0555123456',
      email: 'vendor@souqplus.com',
      city: 'الرياض',
      address: 'طريق الملك فهد، حي الملقا',
      description: 'نقدم أفضل المنتجات بأعلى جودة وأفضل أسعار في المملكة مع توصيل سريع.',
      logoUrl: null,
      hasDelivery: true,
      deliveryFee: 15.0,
      isOpen: true,
      rating: 4.9,
      productsCount: 15,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'store_name': storeName,
      'owner_name': ownerName,
      'phone': phone,
      'email': email,
      'city': city,
      'address': address,
      'description': description,
      'logo_url': logoUrl,
      'has_delivery': hasDelivery,
      'delivery_fee': deliveryFee,
      'is_open': isOpen,
      'rating': rating,
      'products_count': productsCount,
    };
  }
}
