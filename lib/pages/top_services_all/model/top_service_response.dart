import 'dart:convert';

TopServicesResponse topServicesResponseFromJson(String str) => TopServicesResponse.fromJson(json.decode(str));

String topServicesResponseToJson(TopServicesResponse data) => json.encode(data.toJson());

class TopServicesResponse {
  bool? status;
  String? message;
  List<AllServiceList>? services;

  TopServicesResponse({
    this.status,
    this.message,
    this.services,
  });

  factory TopServicesResponse.fromJson(Map<String, dynamic> json) => TopServicesResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        services: json["services"] == null ? [] : List<AllServiceList>.from(json["services"]!.map((x) => AllServiceList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "services": services == null ? [] : List<dynamic>.from(services!.map((x) => x.toJson())),
      };
}

class AllServiceList {
  int? id;
  int? catId;
  int? userId;
  String? name;
  String? discount;
  String? landingPrice;
  String? mopPrice;
  String? description;
  String? image;
  int? status;
  String? shopName;
  String? shopLogo;
  String? catName;

  AllServiceList({
    this.id,
    this.catId,
    this.userId,
    this.name,
    this.discount,
    this.landingPrice,
    this.mopPrice,
    this.description,
    this.image,
    this.status,
    this.shopName,
    this.shopLogo,
    this.catName,
  });

  factory AllServiceList.fromJson(Map<String, dynamic> json) => AllServiceList(
        id: json["id"] ?? 0,
        catId: json["cat_id"] ?? 0,
        userId: json["user_id"] ?? 0,
        name: json["name"] ?? "",
        discount: json["discount"] ?? "",
        landingPrice: json["landing_price"] ?? "",
        mopPrice: json["mop_price"] ?? "",
        description: json["description"] ?? "",
        image: json["image"] ?? "",
        status: json["status"] ?? 0,
        shopName: json["shop_name"] ?? "",
        shopLogo: json["shop_logo"] ?? "",
        catName: json["cat_name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "cat_id": catId,
        "user_id": userId,
        "name": name,
        "discount": discount,
        "landing_price": landingPrice,
        "mop_price": mopPrice,
        "description": description,
        "image": image,
        "status": status,
        "shop_name": shopName,
        "shop_logo": shopLogo,
        "cat_name": catName,
      };
}
