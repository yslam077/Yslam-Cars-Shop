import 'dart:convert';

/// Ответ сервера вида {"data": [ ... ]}
List<CategoryViewModel> categoryViewListFromJson(String source) =>
    ((jsonDecode(source) as Map<String, dynamic>)['data'] as List<dynamic>)
        .map((e) => CategoryViewModel.fromJson(e as Map<String, dynamic>))
        .toList();

String categoryViewListToJson(List<CategoryViewModel> list) =>
    jsonEncode({'data': list.map((e) => e.toJson()).toList()});

DateTime? _parseDate(dynamic value) =>
    value is String ? DateTime.tryParse(value) : null;

class CategoryViewModel {
  final int id;
  final int? shopId;
  final int? categoryId;
  final String name;
  final String nameRu;
  final String nameEng;
  final String description;
  final String price;
  final String currency;
  final String? compareAtPrice;
  final String? sku;
  final String? barcode;
  final num weight;
  final int stock;
  final List<String> tags;
  final String handle;
  final String? seoTitle;
  final String? seoDescription;
  final String rating;
  final int reviewCount;
  final int soldCount;
  final int status;
  final String? costPrice;
  final bool isPhysical;
  final bool trackInventory;
  final bool sellWhenOutOfStock;
  final bool isActive;
  final int? brandId;
  final int? supplierId;
  final String? colorHex;
  final bool isPublished;
  final DateTime? scheduledAt;
  final String? createdBy;
  final int moderationStatus;
  final String? moderationNote;
  final DateTime? moderatedAt;
  final String? moderatedBy;
  final bool turboActive;
  final DateTime? turboBoostedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final CategoryViewCategoryModel? category;
  final CategoryViewShopModel? shop;
  final dynamic brand;
  final List<CategoryViewDeliveryTypeModel> deliveryTypes;
  final CategoryViewColorModel? color;
  final List<dynamic> variants;
  final List<CategoryViewProductMediaModel> productMedia;
  final List<dynamic> models3d;
  final String? brandLogo;

  const CategoryViewModel({
    required this.id,
    this.shopId,
    this.categoryId,
    required this.name,
    required this.nameRu,
    required this.nameEng,
    required this.description,
    required this.price,
    required this.currency,
    this.compareAtPrice,
    this.sku,
    this.barcode,
    required this.weight,
    required this.stock,
    this.tags = const [],
    required this.handle,
    this.seoTitle,
    this.seoDescription,
    required this.rating,
    required this.reviewCount,
    required this.soldCount,
    required this.status,
    this.costPrice,
    required this.isPhysical,
    required this.trackInventory,
    required this.sellWhenOutOfStock,
    required this.isActive,
    this.brandId,
    this.supplierId,
    this.colorHex,
    required this.isPublished,
    this.scheduledAt,
    this.createdBy,
    required this.moderationStatus,
    this.moderationNote,
    this.moderatedAt,
    this.moderatedBy,
    required this.turboActive,
    this.turboBoostedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.category,
    this.shop,
    this.brand,
    this.deliveryTypes = const [],
    this.color,
    this.variants = const [],
    this.productMedia = const [],
    this.models3d = const [],
    this.brandLogo,
  });

  factory CategoryViewModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewModel(
      id: json['id'] as int,
      shopId: json['shop_id'] as int?,
      categoryId: json['category_id'] as int?,
      name: json['name'] as String? ?? '',
      nameRu: json['name_ru'] as String? ?? '',
      nameEng: json['name_eng'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as String? ?? '0',
      currency: json['currency'] as String? ?? '',
      compareAtPrice: json['compare_at_price'] as String?,
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      weight: json['weight'] as num? ?? 0,
      stock: json['stock'] as int? ?? 0,
      tags: List<String>.from(json['tags'] as List<dynamic>? ?? []),
      handle: json['handle'] as String? ?? '',
      seoTitle: json['seo_title'] as String?,
      seoDescription: json['seo_description'] as String?,
      rating: json['rating'] as String? ?? '0',
      reviewCount: json['review_count'] as int? ?? 0,
      soldCount: json['sold_count'] as int? ?? 0,
      status: json['status'] as int? ?? 0,
      costPrice: json['cost_price']?.toString(),
      isPhysical: json['is_physical'] as bool? ?? false,
      trackInventory: json['track_inventory'] as bool? ?? false,
      sellWhenOutOfStock: json['sell_when_out_of_stock'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? false,
      brandId: json['brand_id'] as int?,
      supplierId: json['supplier_id'] as int?,
      colorHex: json['color_hex'] as String?,
      isPublished: json['is_published'] as bool? ?? false,
      scheduledAt: _parseDate(json['scheduled_at']),
      createdBy: json['createdBy'] as String?,
      moderationStatus: json['moderation_status'] as int? ?? 0,
      moderationNote: json['moderation_note'] as String?,
      moderatedAt: _parseDate(json['moderated_at']),
      moderatedBy: json['moderated_by'] as String?,
      turboActive: json['turbo_active'] as bool? ?? false,
      turboBoostedAt: _parseDate(json['turbo_boosted_at']),
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      deletedAt: _parseDate(json['deletedAt']),
      category: json['category'] == null
          ? null
          : CategoryViewCategoryModel.fromJson(
              json['category'] as Map<String, dynamic>),
      shop: json['shop'] == null
          ? null
          : CategoryViewShopModel.fromJson(json['shop'] as Map<String, dynamic>),
      brand: json['brand'],
      deliveryTypes: (json['deliveryTypes'] as List<dynamic>?)
              ?.map((e) =>
                  CategoryViewDeliveryTypeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      color: json['color'] == null
          ? null
          : CategoryViewColorModel.fromJson(json['color'] as Map<String, dynamic>),
      variants: json['variants'] as List<dynamic>? ?? const [],
      productMedia: (json['productMedia'] as List<dynamic>?)
              ?.map((e) =>
                  CategoryViewProductMediaModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      models3d: json['models3d'] as List<dynamic>? ?? const [],
      brandLogo: json['brand_logo'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'shop_id': shopId,
      'category_id': categoryId,
      'name': name,
      'name_ru': nameRu,
      'name_eng': nameEng,
      'description': description,
      'price': price,
      'currency': currency,
      'compare_at_price': compareAtPrice,
      'sku': sku,
      'barcode': barcode,
      'weight': weight,
      'stock': stock,
      'tags': tags,
      'handle': handle,
      'seo_title': seoTitle,
      'seo_description': seoDescription,
      'rating': rating,
      'review_count': reviewCount,
      'sold_count': soldCount,
      'status': status,
      'cost_price': costPrice,
      'is_physical': isPhysical,
      'track_inventory': trackInventory,
      'sell_when_out_of_stock': sellWhenOutOfStock,
      'is_active': isActive,
      'brand_id': brandId,
      'supplier_id': supplierId,
      'color_hex': colorHex,
      'is_published': isPublished,
      'scheduled_at': scheduledAt?.toIso8601String(),
      'createdBy': createdBy,
      'moderation_status': moderationStatus,
      'moderation_note': moderationNote,
      'moderated_at': moderatedAt?.toIso8601String(),
      'moderated_by': moderatedBy,
      'turbo_active': turboActive,
      'turbo_boosted_at': turboBoostedAt?.toIso8601String(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'deletedAt': deletedAt?.toIso8601String(),
      'category': category?.toJson(),
      'shop': shop?.toJson(),
      'brand': brand,
      'deliveryTypes': deliveryTypes.map((e) => e.toJson()).toList(),
      'color': color?.toJson(),
      'variants': variants,
      'productMedia': productMedia.map((e) => e.toJson()).toList(),
      'models3d': models3d,
      'brand_logo': brandLogo,
    };
  }

  String localizedName(String languageCode) {
    switch (languageCode) {
      case 'ru':
        return nameRu;
      case 'en':
        return nameEng;
      default:
        return name;
    }
  }

  /// Ссылка на первое фото
  String? get imageUrl =>
      productMedia.isEmpty ? null : productMedia.first.media?.url;
}

class CategoryViewCategoryModel {
  final int id;
  final String name;

  const CategoryViewCategoryModel({required this.id, required this.name});

  factory CategoryViewCategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewCategoryModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

class CategoryViewShopModel {
  final int id;
  final String name;
  final bool isVerified;
  final int? planId;
  final dynamic plan;
  final bool hasBlueBadge;

  const CategoryViewShopModel({
    required this.id,
    required this.name,
    required this.isVerified,
    this.planId,
    this.plan,
    required this.hasBlueBadge,
  });

  factory CategoryViewShopModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewShopModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      isVerified: json['is_verified'] as bool? ?? false,
      planId: json['plan_id'] as int?,
      plan: json['plan'],
      hasBlueBadge: json['has_blue_badge'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'is_verified': isVerified,
      'plan_id': planId,
      'plan': plan,
      'has_blue_badge': hasBlueBadge,
    };
  }
}

class CategoryViewDeliveryTypeModel {
  final int id;
  final String name;
  final String nameRu;
  final String nameEn;
  final String code;
  final bool isActive;
  final int sortOrder;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CategoryViewDeliveryTypeModel({
    required this.id,
    required this.name,
    required this.nameRu,
    required this.nameEn,
    required this.code,
    required this.isActive,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryViewDeliveryTypeModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewDeliveryTypeModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      nameRu: json['name_ru'] as String? ?? '',
      nameEn: json['name_en'] as String? ?? '',
      code: json['code'] as String? ?? '',
      isActive: json['is_active'] as bool? ?? false,
      sortOrder: json['sort_order'] as int? ?? 0,
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_ru': nameRu,
      'name_en': nameEn,
      'code': code,
      'is_active': isActive,
      'sort_order': sortOrder,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

class CategoryViewColorModel {
  final int id;
  final String name;
  final String hex;

  const CategoryViewColorModel({required this.id, required this.name, required this.hex});

  factory CategoryViewColorModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewColorModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      hex: json['hex'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'hex': hex};
}

class CategoryViewProductMediaModel {
  final int id;
  final int productId;
  final String mediaId;
  final int? variantId;
  final String role;
  final int sortOrder;
  final CategoryViewMediaModel? media;

  const CategoryViewProductMediaModel({
    required this.id,
    required this.productId,
    required this.mediaId,
    this.variantId,
    required this.role,
    required this.sortOrder,
    this.media,
  });

  factory CategoryViewProductMediaModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewProductMediaModel(
      id: json['id'] as int,
      productId: json['product_id'] as int,
      mediaId: json['media_id'] as String? ?? '',
      variantId: json['variant_id'] as int?,
      role: json['role'] as String? ?? '',
      sortOrder: json['sort_order'] as int? ?? 0,
      media: json['media'] == null
          ? null
          : CategoryViewMediaModel.fromJson(json['media'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'media_id': mediaId,
      'variant_id': variantId,
      'role': role,
      'sort_order': sortOrder,
      'media': media?.toJson(),
    };
  }
}

class CategoryViewMediaModel {
  final String id;
  final String url;
  final String? thumbnailUrl;

  const CategoryViewMediaModel({required this.id, required this.url, this.thumbnailUrl});

  factory CategoryViewMediaModel.fromJson(Map<String, dynamic> json) {
    return CategoryViewMediaModel(
      id: json['id'] as String,
      url: json['url'] as String? ?? '',
      thumbnailUrl: json['thumbnail_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() =>
      {'id': id, 'url': url, 'thumbnail_url': thumbnailUrl};
}