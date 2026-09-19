class OrderItemEntity {
  final String productId;
  final String productName;
  final double price;
  final int quantity;

  const OrderItemEntity({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;
}

class OrderEntity {
  final String id;
  final String orderNumber;
  final String customerName;
  final String customerPhone;
  final String shippingAddress;
  final List<OrderItemEntity> items;
  final double totalPrice;
  final String status; // 'new', 'accepted', 'in_prep', 'ready', 'completed', 'rejected'
  final DateTime createdAt;
  final String? rejectionReason;

  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.customerName,
    required this.customerPhone,
    required this.shippingAddress,
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
    this.rejectionReason,
  });

  String get statusArabic {
    switch (status) {
      case 'new':
        return 'جديد';
      case 'accepted':
        return 'مقبول';
      case 'in_prep':
        return 'قيد التجهيز';
      case 'ready':
        return 'جاهز للتسليم';
      case 'completed':
        return 'مكتمل';
      case 'rejected':
        return 'مرفوض';
      default:
        return status;
    }
  }
}

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.orderNumber,
    required super.customerName,
    required super.customerPhone,
    required super.shippingAddress,
    required super.items,
    required super.totalPrice,
    required super.status,
    required super.createdAt,
    super.rejectionReason,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    var rawItems = json['items'] as List? ?? [];
    List<OrderItemEntity> itemsList = rawItems.map((item) {
      return OrderItemEntity(
        productId: item['product_id']?.toString() ?? '',
        productName: item['product_name'] as String? ?? 'منتج',
        price: (item['price'] as num?)?.toDouble() ?? 0.0,
        quantity: item['quantity'] as int? ?? 1,
      );
    }).toList();

    return OrderModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      orderNumber: json['order_number'] as String? ?? '#ORD-000',
      customerName: json['customer_name'] as String? ?? 'عميل',
      customerPhone: json['customer_phone'] as String? ?? '0500000000',
      shippingAddress: json['shipping_address'] as String? ?? 'الرياض - حي النفل',
      items: itemsList,
      totalPrice: (json['total_price'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'new',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      rejectionReason: json['rejection_reason'] as String?,
    );
  }

  static List<OrderModel> mockList() {
    return [
      OrderModel(
        id: 'ord_101',
        orderNumber: '#ORD-8821',
        customerName: 'عبدالله العتيبي',
        customerPhone: '0551122334',
        shippingAddress: 'الرياض - حي النرجس، شارع أنس بن مالك',
        items: const [
          OrderItemEntity(productId: 'p1', productName: 'سماعات بلوتوث لاسلكية', price: 249.0, quantity: 1),
          OrderItemEntity(productId: 'p3', productName: 'حقيبة ظهر ضد الماء', price: 120.0, quantity: 1),
        ],
        totalPrice: 369.0,
        status: 'new',
        createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
      ),
      OrderModel(
        id: 'ord_102',
        orderNumber: '#ORD-8820',
        customerName: 'سارة القحطاني',
        customerPhone: '0569988776',
        shippingAddress: 'جدة - حي الشاطئ، كوبري المربع',
        items: const [
          OrderItemEntity(productId: 'p2', productName: 'ساعة ذكية مقاومة للماء', price: 399.0, quantity: 2),
        ],
        totalPrice: 798.0,
        status: 'accepted',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      OrderModel(
        id: 'ord_103',
        orderNumber: '#ORD-8819',
        customerName: 'محمد الشهري',
        customerPhone: '0543322110',
        shippingAddress: 'الدمام - حي الفيصلية',
        items: const [
          OrderItemEntity(productId: 'p1', productName: 'سماعات بلوتوث لاسلكية', price: 249.0, quantity: 2),
        ],
        totalPrice: 498.0,
        status: 'completed',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }
}
