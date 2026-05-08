import 'dart:convert';

AccessoriesCategoryResponse accessoriesCategoryResponseFromJson(String str) => AccessoriesCategoryResponse.fromJson(json.decode(str));

String accessoriesCategoryResponseToJson(AccessoriesCategoryResponse data) => json.encode(data.toJson());

class AccessoriesCategoryResponse {
  bool? status;
  String? message;
  List<AccessoriesCategory>? accessoriesCategory;

  AccessoriesCategoryResponse({
    this.status,
    this.message,
    this.accessoriesCategory,
  });

  factory AccessoriesCategoryResponse.fromJson(Map<String, dynamic> json) => AccessoriesCategoryResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        accessoriesCategory: json["accessories_category"] == null
            ? []
            : List<AccessoriesCategory>.from(json["accessories_category"]!.map((x) => AccessoriesCategory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "accessories_category": accessoriesCategory == null ? [] : List<dynamic>.from(accessoriesCategory!.map((x) => x.toJson())),
      };
}

class AccessoriesCategory {
  int? id;
  int? userId;
  String? catName;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  AccessoriesCategory({
    this.id,
    this.userId,
    this.catName,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory AccessoriesCategory.fromJson(Map<String, dynamic> json) => AccessoriesCategory(
        id: json["id"] ?? 0,
        userId: json["user_id"] ?? 0,
        catName: json["cat_name"] ?? "",
        status: json["status"] ?? 0,
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "cat_name": catName,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
