import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int id;
  final String name;
  final String slug;
  final int parentId;
  final int status; // 0: inactive, 1: active
  final int sortOrder;
  final List<Category>? children;

  const Category({
    required this.id,
    required this.name,
    required this.slug,
    this.parentId = 0,
    this.status = 1,
    this.sortOrder = 0,
    this.children,
  });

  bool get isActive => status == 1;
  bool get isRootCategory => parentId == 0;
  bool get hasChildren => children != null && children!.isNotEmpty;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      parentId: json['parentId'] ?? 0,
      status: json['status'] ?? 1,
      sortOrder: json['sortOrder'] ?? 0,
      children: json['children'] != null
          ? (json['children'] as List).map((e) => Category.fromJson(e)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'parentId': parentId,
      'status': status,
      'sortOrder': sortOrder,
      if (children != null) 'children': children!.map((e) => e.toJson()).toList(),
    };
  }

  Category copyWith({
    int? id,
    String? name,
    String? slug,
    int? parentId,
    int? status,
    int? sortOrder,
    List<Category>? children,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      parentId: parentId ?? this.parentId,
      status: status ?? this.status,
      sortOrder: sortOrder ?? this.sortOrder,
      children: children ?? this.children,
    );
  }

  @override
  List<Object?> get props => [id, name, slug, parentId, status, sortOrder, children];
}
