import 'dart:convert';

/// Парсинг списка категорий из строки JSON.
List<CategoryModel> categoryListFromJson(String source) =>
    (jsonDecode(source) as List<dynamic>)
        .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
        .toList();

String categoryListToJson(List<CategoryModel> list) =>
    jsonEncode(list.map((e) => e.toJson()).toList());

class CategoryModel {
  final int id;
  final int? parentId;
  final String name;
  final String nameRu;
  final String nameEng;
  final String slug;
  final String? icon;
  final String? image;
  final String? thumbnail;
  final int order;
  final String? seoTitle;
  final String? seoDescription;
  final int status;
  final String? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final List<CategoryModel> children;

  const CategoryModel({
    required this.id,
    this.parentId,
    required this.name,
    required this.nameRu,
    required this.nameEng,
    required this.slug,
    this.icon,
    this.image,
    this.thumbnail,
    required this.order,
    this.seoTitle,
    this.seoDescription,
    required this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.children = const [],
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      parentId: json['parent_id'] as int?,
      name: json['name'] as String? ?? '',
      nameRu: json['name_ru'] as String? ?? '',
      nameEng: json['name_eng'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      icon: json['icon'] as String?,
      image: json['image'] as String?,
      thumbnail: json['thumbnail'] as String?,
      order: json['order'] as int? ?? 0,
      seoTitle: json['seo_title'] as String?,
      seoDescription: json['seo_description'] as String?,
      status: json['status'] as int? ?? 0,
      createdBy: json['createdBy'] as String?,
      createdAt: _parseDate(json['createdAt']),
      updatedAt: _parseDate(json['updatedAt']),
      deletedAt: _parseDate(json['deletedAt']),
      children:
          (json['children'] as List<dynamic>?)
              ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_id': parentId,
      'name': name,
      'name_ru': nameRu,
      'name_eng': nameEng,
      'slug': slug,
      'icon': icon,
      'image': image,
      'thumbnail': thumbnail,
      'order': order,
      'seo_title': seoTitle,
      'seo_description': seoDescription,
      'status': status,
      'createdBy': createdBy,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'deletedAt': deletedAt?.toIso8601String(),
      'children': children.map((e) => e.toJson()).toList(),
    };
  }

  /// Название по коду языка: 'ru', 'en', иначе туркменское.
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

  bool get hasChildren => children.isNotEmpty;

  static DateTime? _parseDate(dynamic value) =>
      value is String ? DateTime.tryParse(value) : null;
}
