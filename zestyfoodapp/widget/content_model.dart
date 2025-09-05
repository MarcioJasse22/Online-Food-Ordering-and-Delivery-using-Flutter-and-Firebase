class ContentModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String type;
  final Map<String, dynamic> metadata;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  ContentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.type,
    this.metadata = const {},
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      type: json['type'] ?? '',
      metadata: json['metadata'] ?? {},
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      isActive: json['is_active'] ?? json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'type': type,
      'metadata': metadata,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'is_active': isActive,
    };
  }

  ContentModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    String? type,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return ContentModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ContentModel(id: $id, title: $title, type: $type, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContentModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Specific content types
class BannerContent extends ContentModel {
  final String actionUrl;
  final String actionText;
  final Duration displayDuration;
  final int priority;

  BannerContent({
    required super.id,
    required super.title,
    required super.description,
    required super.imageUrl,
    required this.actionUrl,
    required this.actionText,
    this.displayDuration = const Duration(seconds: 5),
    this.priority = 1,
    super.metadata,
    required super.createdAt,
    required super.updatedAt,
    super.isActive,
  }) : super(type: 'banner');

  factory BannerContent.fromJson(Map<String, dynamic> json) {
    return BannerContent(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      actionUrl: json['action_url'] ?? json['actionUrl'] ?? '',
      actionText: json['action_text'] ?? json['actionText'] ?? '',
      displayDuration: json['display_duration'] != null 
          ? Duration(seconds: json['display_duration']) 
          : const Duration(seconds: 5),
      priority: json['priority'] ?? 1,
      metadata: json['metadata'] ?? {},
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      isActive: json['is_active'] ?? json['isActive'] ?? true,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'action_url': actionUrl,
      'action_text': actionText,
      'display_duration': displayDuration.inSeconds,
      'priority': priority,
    };
  }
}

class NotificationContent extends ContentModel {
  final String notificationType;
  final String targetScreen;
  final Map<String, dynamic> payload;
  final bool isRead;
  final DateTime? readAt;

  NotificationContent({
    required super.id,
    required super.title,
    required super.description,
    required super.imageUrl,
    required this.notificationType,
    required this.targetScreen,
    this.payload = const {},
    this.isRead = false,
    this.readAt,
    super.metadata,
    required super.createdAt,
    required super.updatedAt,
    super.isActive,
  }) : super(type: 'notification');

  factory NotificationContent.fromJson(Map<String, dynamic> json) {
    return NotificationContent(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      notificationType: json['notification_type'] ?? json['notificationType'] ?? '',
      targetScreen: json['target_screen'] ?? json['targetScreen'] ?? '',
      payload: json['payload'] ?? {},
      isRead: json['is_read'] ?? json['isRead'] ?? false,
      readAt: json['read_at'] != null 
          ? DateTime.parse(json['read_at']) 
          : null,
      metadata: json['metadata'] ?? {},
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      isActive: json['is_active'] ?? json['isActive'] ?? true,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'notification_type': notificationType,
      'target_screen': targetScreen,
      'payload': payload,
      'is_read': isRead,
      'read_at': readAt?.toIso8601String(),
    };
  }

  NotificationContent markAsRead() {
    return NotificationContent(
      id: id,
      title: title,
      description: description,
      imageUrl: imageUrl,
      notificationType: notificationType,
      targetScreen: targetScreen,
      payload: payload,
      isRead: true,
      readAt: DateTime.now(),
      metadata: metadata,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      isActive: isActive,
    );
  }
}

class PromotionalContent extends ContentModel {
  final String promoCode;
  final double discountPercentage;
  final double minimumOrderAmount;
  final DateTime validFrom;
  final DateTime validUntil;
  final int maxUsage;
  final int currentUsage;
  final List<String> applicableCategories;
  final List<String> excludedItems;

  PromotionalContent({
    required super.id,
    required super.title,
    required super.description,
    required super.imageUrl,
    required this.promoCode,
    required this.discountPercentage,
    required this.minimumOrderAmount,
    required this.validFrom,
    required this.validUntil,
    this.maxUsage = -1, // -1 means unlimited
    this.currentUsage = 0,
    this.applicableCategories = const [],
    this.excludedItems = const [],
    super.metadata,
    required super.createdAt,
    required super.updatedAt,
    super.isActive,
  }) : super(type: 'promotional');

  factory PromotionalContent.fromJson(Map<String, dynamic> json) {
    return PromotionalContent(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? json['imageUrl'] ?? '',
      promoCode: json['promo_code'] ?? json['promoCode'] ?? '',
      discountPercentage: (json['discount_percentage'] ?? json['discountPercentage'] ?? 0.0).toDouble(),
      minimumOrderAmount: (json['minimum_order_amount'] ?? json['minimumOrderAmount'] ?? 0.0).toDouble(),
      validFrom: json['valid_from'] != null 
          ? DateTime.parse(json['valid_from']) 
          : DateTime.now(),
      validUntil: json['valid_until'] != null 
          ? DateTime.parse(json['valid_until']) 
          : DateTime.now().add(const Duration(days: 30)),
      maxUsage: json['max_usage'] ?? json['maxUsage'] ?? -1,
      currentUsage: json['current_usage'] ?? json['currentUsage'] ?? 0,
      applicableCategories: List<String>.from(json['applicable_categories'] ?? json['applicableCategories'] ?? []),
      excludedItems: List<String>.from(json['excluded_items'] ?? json['excludedItems'] ?? []),
      metadata: json['metadata'] ?? {},
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : DateTime.now(),
      isActive: json['is_active'] ?? json['isActive'] ?? true,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'promo_code': promoCode,
      'discount_percentage': discountPercentage,
      'minimum_order_amount': minimumOrderAmount,
      'valid_from': validFrom.toIso8601String(),
      'valid_until': validUntil.toIso8601String(),
      'max_usage': maxUsage,
      'current_usage': currentUsage,
      'applicable_categories': applicableCategories,
      'excluded_items': excludedItems,
    };
  }

  bool get isValid {
    final now = DateTime.now();
    return now.isAfter(validFrom) && now.isBefore(validUntil) && isActive;
  }

  bool get isAvailable {
    return isValid && (maxUsage == -1 || currentUsage < maxUsage);
  }

  double calculateDiscount(double orderAmount) {
    if (!isAvailable || orderAmount < minimumOrderAmount) return 0.0;
    return (orderAmount * discountPercentage) / 100;
  }
}
