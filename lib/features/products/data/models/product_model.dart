class ProductEntity {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final int quantity;
  final String category;
  final String? imageUrl;
  final bool isAvailable;
  final String? sku;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.quantity,
    required this.category,
    this.imageUrl,
    required this.isAvailable,
    this.sku,
  });

  bool get isLowStock => quantity <= 5 && quantity > 0;
  bool get isOutOfStock => quantity <= 0;
}

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    super.discountPrice,
    required super.quantity,
    required super.category,
    super.imageUrl,
    required super.isAvailable,
    super.sku,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPrice: (json['discountPrice'] as num?)?.toDouble() ?? (json['discount_price'] as num?)?.toDouble(),
      quantity: json['quantity'] as int? ?? json['stock'] as int? ?? 0,
      category: json['category'] as String? ?? 'عام',
      imageUrl: json['imageUrl'] as String? ?? json['image'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? json['is_available'] as bool? ?? true,
      sku: json['sku'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discount_price': discountPrice,
      'quantity': quantity,
      'category': category,
      'image_url': imageUrl,
      'is_available': isAvailable,
      'sku': sku,
    };
  }

  static List<ProductModel> mockList() {
    return const [
      ProductModel(
        id: 'p1',
        name: 'سماعات بلوتوث لاسلكية عازلة للضوضاء',
        description: 'سماعات صوتية عالية الجودة مع بطارية تدوم حتى 30 ساعة وإلغاء الضوضاء النشط.',
        price: 299.0,
        discountPrice: 249.0,
        quantity: 15,
        category: 'إلكترونيات',
        imageUrl: null,
        isAvailable: true,
        sku: 'AUDIO-BLU-001',
      ),
      ProductModel(
        id: 'p2',
        name: 'ساعة ذكية مقاومة للماء مع مراقب اللياقة البدنية',
        description: 'ساعة ذكية بشاشة AMOLED تدعم قياس نبضات القلب ونسبة الأكسجين.',
        price: 450.0,
        discountPrice: 399.0,
        quantity: 3, // Low stock demo
        category: 'إلكترونيات',
        imageUrl: null,
        isAvailable: true,
        sku: 'SMART-WATCH-002',
      ),
      ProductModel(
        id: 'p3',
        name: 'حقيبة ظهر للكمبيوتر المحمول ضد الماء',
        description: 'حقيبة عملية متعددة الجيوب مزودة بمنفذ شحن USB.',
        price: 120.0,
        discountPrice: null,
        quantity: 25,
        category: 'موضة واكسسوارات',
        imageUrl: null,
        isAvailable: true,
        sku: 'BAG-LAP-003',
      ),
      ProductModel(
        id: 'p4',
        name: 'شاحن سريع بقدرة 65 واط متعدد المنافذ',
        description: 'شاحن جداري بتقنية GaN لشحن الهاتف واللابتوب بسرعات فائقة.',
        price: 85.0,
        discountPrice: null,
        quantity: 0, // Out of stock demo
        category: 'إلكترونيات',
        imageUrl: null,
        isAvailable: false,
        sku: 'CHG-GAN-004',
      ),
    ];
  }
}
