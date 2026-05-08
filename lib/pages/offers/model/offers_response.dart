import 'dart:convert';

OffersResponse offersResponseFromJson(String str) => OffersResponse.fromJson(json.decode(str));

String offersResponseToJson(OffersResponse data) => json.encode(data.toJson());

class OffersResponse {
  bool? status;
  String? message;
  List<Offer>? offers;

  OffersResponse({
    this.status,
    this.message,
    this.offers,
  });

  factory OffersResponse.fromJson(Map<String, dynamic> json) => OffersResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        offers: json["offers"] == null ? [] : List<Offer>.from(json["offers"]!.map((x) => Offer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "offers": offers == null ? [] : List<dynamic>.from(offers!.map((x) => x.toJson())),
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
  String? shopName;
  String? shopLogo;

  Offer({
    this.id,
    this.userId,
    this.name,
    this.startDate,
    this.endDate,
    this.image,
    this.description,
    this.status,
    this.shopName,
    this.shopLogo,
  });

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
    id: json["id"]??0,
    userId: json["user_id"]??0,
    name: json["name"]??"",
    startDate: json["start_date"] ??"",
    endDate: json["end_date"] ??"",
    image: json["image"]??"",
    description: json["description"]??"",
    status: json["status"]??0,
    shopName: json["shop_name"]??"",
    shopLogo: json["shop_logo"]??"",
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
    "shop_name": shopName,
    "shop_logo": shopLogo,
  };
}
