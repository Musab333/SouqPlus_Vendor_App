class NotificationEntity {
  final String id;
  final String title;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final String? type; // 'order', 'stock', 'system'

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
    required this.isRead,
    this.type,
  });
}

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.title,
    required super.message,
    required super.createdAt,
    required super.isRead,
    super.type,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? 'إشعار جديد',
      message: json['message'] as String? ?? '',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : DateTime.now(),
      isRead: json['is_read'] as bool? ?? false,
      type: json['type'] as String? ?? 'system',
    );
  }

  static List<NotificationModel> mockList() {
    return [
      NotificationModel(
        id: 'n1',
        title: 'لديك طلب جديد 🛒',
        message: 'قام العميل عبدالله العتيبي بطلب منتجات جديدة من متجرك (#ORD-8821).',
        createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
        isRead: false,
        type: 'order',
      ),
      NotificationModel(
        id: 'n2',
        title: 'تنبيه مخزون منخفض ⚠️',
        message: 'المنتج "ساعة ذكية مقاومة للماء" أوشك على النفاد (المتبقي 3 قطع فقط).',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        isRead: true,
        type: 'stock',
      ),
      NotificationModel(
        id: 'n3',
        title: 'تم اكتمال طلب بنجاح ✅',
        message: 'تم توصيل الطلب #ORD-8819 إلى العميل وتسليم المبلغ لحسابك.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
        type: 'order',
      ),
    ];
  }
}
