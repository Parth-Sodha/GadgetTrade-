// To parse this JSON data, do
//
//     final shopDetailsResponse = shopDetailsResponseFromJson(jsonString);

import 'dart:convert';

import 'package:gadge_trade_plus/common_model/products_reponse.dart';

ShopDetailsResponse shopDetailsResponseFromJson(String str) => ShopDetailsResponse.fromJson(json.decode(str));

String shopDetailsResponseToJson(ShopDetailsResponse data) => json.encode(data.toJson());

class ShopDetailsResponse {
  bool? status;
  String? message;
  Shopdetail? shopdetail;

  ShopDetailsResponse({
    this.status,
    this.message,
    this.shopdetail,
  });

  factory ShopDetailsResponse.fromJson(Map<String, dynamic> json) => ShopDetailsResponse(
    status: json["status"],
    message: json["message"],
    shopdetail: json["shopdetail"] == null ? null : Shopdetail.fromJson(json["shopdetail"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "shopdetail": shopdetail?.toJson(),
  };
}

class Shopdetail {
  int? userId;
  String? userName;
  String? shopName;
  String? logo;
  TimingJson? timingJson;
  String? description;
  String? website;
  String? userEmail;
  String? userMobile;
  String? address;
  String? latitude;
  String? longitude;
  String? userType;
  int? rating;
  String? pincode;
  String? userProfile;
  List<Offer>? offers;
  List<ProductData>? products;
  List<AccessoriesCategory>? accessoriesCategory;
  List<ProductData>? accessories;
  List<Service>? services;
  List<AccessoriesCategory>? attachments;

  Shopdetail({
    this.userId,
    this.userName,
    this.shopName,
    this.logo,
    this.timingJson,
    this.description,
    this.website,
    this.userEmail,
    this.userMobile,
    this.address,
    this.latitude,
    this.longitude,
    this.userType,
    this.rating,
    this.pincode,
    this.userProfile,
    this.offers,
    this.products,
    this.accessoriesCategory,
    this.accessories,
    this.services,
    this.attachments,
  });

  factory Shopdetail.fromJson(Map<String, dynamic> json) => Shopdetail(
    userId: json["user_id"],
    userName: json["user_name"],
    shopName: json["shop_name"],
    logo: json["logo"],
    timingJson: json["timing_json"] == null ? null : TimingJson.fromJson(json["timing_json"]),
    description: json["description"],
    website: json["website"],
    userEmail: json["user_email"],
    userMobile: json["user_mobile"],
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    userType: json["user_type"],
    rating: json["rating"],
    pincode: json["pincode"],
    userProfile: json["user_profile"],
    offers: json["offers"] == null ? [] : List<Offer>.from(json["offers"]!.map((x) => Offer.fromJson(x))),
    products: json["products"] == null ? [] : List<ProductData>.from(json["products"]!.map((x) => ProductData.fromJson(x))),
    accessoriesCategory: json["accessories_category"] == null ? [] : List<AccessoriesCategory>.from(json["accessories_category"]!.map((x) => AccessoriesCategory.fromJson(x))),
    accessories: json["accessories"] == null ? [] : List<ProductData>.from(json["accessories"]!.map((x) => ProductData.fromJson(x))),
    services: json["services"] == null ? [] : List<Service>.from(json["services"]!.map((x) => Service.fromJson(x))),
    attachments: json["attachments"] == null ? [] : List<AccessoriesCategory>.from(json["attachments"]!.map((x) => AccessoriesCategory.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "user_name": userName,
    "shop_name": shopName,
    "logo": logo,
    "timing_json": timingJson?.toJson(),
    "description": description,
    "website": website,
    "user_email": userEmail,
    "user_mobile": userMobile,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "user_type": userType,
    "rating": rating,
    "pincode": pincode,
    "user_profile": userProfile,
    "offers": offers == null ? [] : List<dynamic>.from(offers!.map((x) => x.toJson())),
    "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    "accessories_category": accessoriesCategory == null ? [] : List<dynamic>.from(accessoriesCategory!.map((x) => x.toJson())),
    "accessories": accessories == null ? [] : List<dynamic>.from(accessories!.map((x) => x.toJson())),

    "services": services == null ? [] : List<dynamic>.from(services!.map((x) => x.toJson())),
    "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x.toJson())),
  };
}

class AccessoriesCategory {
  int? id;
  int? userId;
  String? catName;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? image;
  int? productId;

  AccessoriesCategory({
    this.id,
    this.userId,
    this.catName,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.image,
    this.productId,
  });

  factory AccessoriesCategory.fromJson(Map<String, dynamic> json) => AccessoriesCategory(
    id: json["id"],
    userId: json["user_id"],
    catName: json["cat_name"],
    status: json["status"],
    createdAt: json["created_at"]??"",
    updatedAt: json["updated_at"]??"",
    image: json["image"],
    productId: json["product_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "cat_name": catName,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "image": image,
    "product_id": productId,
  };
}

class Offer {
  int? id;
  int? userId;
  String? name;
  String? startDate;
  String? endDate;
  String? image;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;

  Offer({
    this.id,
    this.userId,
    this.name,
    this.startDate,
    this.endDate,
    this.image,
    this.description,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
    id: json["id"],
    userId: json["user_id"],
    name: json["name"],
    startDate: json["start_date"] ??"",
    endDate: json["end_date"] ??"",
    image: json["image"],
    description: json["description"],
    status: json["status"],
    createdAt: json["created_at"]??"",
    updatedAt: json["updated_at"]??"",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "name": name,
    "start_date": startDate,
    "end_date": endDate,
    "image": image,
    "description": description,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}


class AdditionalInfo {
  String? key;
  String? value;

  AdditionalInfo({
    this.key,
    this.value,
  });

  factory AdditionalInfo.fromJson(Map<String, dynamic> json) => AdditionalInfo(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}

class Service {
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
  String? createdAt;
  String? updatedAt;

  Service({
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
    this.createdAt,
    this.updatedAt,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    catId: json["cat_id"],
    userId: json["user_id"],
    name: json["name"],
    discount: json["discount"],
    landingPrice: json["landing_price"],
    mopPrice: json["mop_price"],
    description: json["description"],
    image: json["image"],
    status: json["status"],
    createdAt: json["created_at"] ??"",
    updatedAt: json["updated_at"] ??"",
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
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

class TimingJson {
  List<Day>? days;

  TimingJson({
    this.days,
  });

  factory TimingJson.fromJson(Map<String, dynamic> json) => TimingJson(
    days: json["days"] == null ? [] : List<Day>.from(json["days"]!.map((x) => Day.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "days": days == null ? [] : List<dynamic>.from(days!.map((x) => x.toJson())),
  };
}

class Day {
  String? name;
  String? fromTime;
  String? toTime;
  bool? status;

  Day({
    this.name,
    this.fromTime,
    this.toTime,
    this.status,
  });

  factory Day.fromJson(Map<String, dynamic> json) => Day(
    name: json["name"],
    fromTime: json["from_time"],
    toTime: json["to_time"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "from_time": fromTime,
    "to_time": toTime,
    "status": status,
  };
}
