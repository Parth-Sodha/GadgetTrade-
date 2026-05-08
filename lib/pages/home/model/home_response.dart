import 'dart:convert';

import 'package:gadge_trade_plus/common_model/products_reponse.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';

HomeResponse homeResponseFromJson(String str) => HomeResponse.fromJson(json.decode(str));

String homeResponseToJson(HomeResponse data) => json.encode(data.toJson());

class HomeResponse {
  bool? status;
  String? message;
  List<SliderList>? slider;
  List<CompanyList>? companyList;
  List<ProductData>? products;
  List<Vendor>? vendors;
  List<Service>? services;

  HomeResponse({
    this.status,
    this.message,
    this.slider,
    this.companyList,
    this.products,
    this.vendors,
    this.services,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) => HomeResponse(
        status: json["status"] ?? 0,
        message: json["message"] ?? "",
        slider: json["slider"] == null ? [] : List<SliderList>.from(json["slider"]!.map((x) => SliderList.fromJson(x))),
        companyList: json["company_list"] == null ? [] : List<CompanyList>.from(json["company_list"]!.map((x) => CompanyList.fromJson(x))),
        products: json["products"] == null ? [] : List<ProductData>.from(json["products"]!.map((x) => ProductData.fromJson(x))),
        vendors: json["vendors"] == null ? [] : List<Vendor>.from(json["vendors"]!.map((x) => Vendor.fromJson(x))),
        services: json["services"] == null ? [] : List<Service>.from(json["services"]!.map((x) => Service.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "slider": slider == null ? [] : List<dynamic>.from(slider!.map((x) => x.toJson())),
        "company_list": companyList == null ? [] : List<dynamic>.from(companyList!.map((x) => x.toJson())),
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "vendors": vendors == null ? [] : List<dynamic>.from(vendors!.map((x) => x.toJson())),
        "services": services == null ? [] : List<dynamic>.from(services!.map((x) => x.toJson())),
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
        key: json["key"] ?? "",
        value: json["value"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "value": value,
      };
}

class SliderList {
  int? id;
  int? productId;
  String? image;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? name;

  SliderList({
    this.id,
    this.productId,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.name,
  });

  factory SliderList.fromJson(Map<String, dynamic> json) => SliderList(
        id: json["id"] ?? 0,
        productId: json["product_id"] ?? 0,
        image: json["image"] ?? "",
        status: json["status"] ?? "",
        createdAt: json["created_at"]??"",
        updatedAt: json["updated_at"]??"",
        name: json["name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "image": image,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "name": name,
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
  String? shopName;
  String? shopLogo;
  String? catName;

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
    this.shopName,
    this.shopLogo,
    this.catName,
  });

  factory Service.fromJson(Map<String, dynamic> json) => Service(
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

class Vendor {
  int? userId;
  String? userName;
  String? shopName;
  String? banner;
  String? logo;
  dynamic userMobile2;
  dynamic userEmail2;
  String? description;
  TimingJson? timingJson;
  String? website;
  String? userEmail;
  String? userMobile;
  String? actualPassword;
  String? userProfile;
  String? address;
  dynamic latitude;
  dynamic longitude;
  String? token;
  String? userType;
  dynamic pincode;
  int? rating;
  dynamic plateform;
  dynamic deviceInfo;
  dynamic deviceId;
  dynamic lastOtp;
  int? appVersion;
  int? userStatus;
  String? createdDate;

  Vendor({
    this.userId,
    this.userName,
    this.shopName,
    this.banner,
    this.logo,
    this.userMobile2,
    this.userEmail2,
    this.description,
    this.timingJson,
    this.website,
    this.userEmail,
    this.userMobile,
    this.actualPassword,
    this.userProfile,
    this.address,
    this.latitude,
    this.longitude,
    this.token,
    this.userType,
    this.pincode,
    this.rating,
    this.plateform,
    this.deviceInfo,
    this.deviceId,
    this.lastOtp,
    this.appVersion,
    this.userStatus,
    this.createdDate,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
        userId: json["user_id"] ?? 0,
        userName: json["user_name"] ?? "",
        shopName: json["shop_name"] ?? "",
        banner: json["banner"] ?? "",
        logo: json["logo"] ?? "",
        userMobile2: json["user_mobile_2"] ?? "",
        userEmail2: json["user_email_2"] ?? "",
        description: json["description"] ?? "",
        timingJson: json["timing_json"] == null ? null : TimingJson.fromJson(json["timing_json"]),
        website: json["website"] ?? "",
        userEmail: json["user_email"] ?? "",
        userMobile: json["user_mobile"] ?? "",
        actualPassword: json["actual_password"] ?? "",
        userProfile: json["user_profile"] ?? "",
        address: json["address"] ?? "",
        latitude: json["latitude"] ?? "",
        longitude: json["longitude"] ?? "",
        token: json["token"] ?? "",
        userType: json["user_type"] ?? "",
        pincode: json["pincode"] ?? "",
        rating: json["rating"] ?? 0,
        plateform: json["plateform"] ?? "",
        deviceInfo: json["device_info"] ?? "",
        deviceId: json["device_id"] ?? "",
        lastOtp: json["last_otp"] ?? "",
        appVersion: json["app_version"] ?? 0,
        userStatus: json["user_status"] ?? 0,
        createdDate: json["created_date"] ??"",
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "user_name": userName,
        "shop_name": shopName,
        "banner": banner,
        "logo": logo,
        "user_mobile_2": userMobile2,
        "user_email_2": userEmail2,
        "description": description,
        "timing_json": timingJson?.toJson(),
        "website": website,
        "user_email": userEmail,
        "user_mobile": userMobile,
        "actual_password": actualPassword,
        "user_profile": userProfile,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
        "token": token,
        "user_type": userType,
        "pincode": pincode,
        "rating": rating,
        "plateform": plateform,
        "device_info": deviceInfo,
        "device_id": deviceId,
        "last_otp": lastOtp,
        "app_version": appVersion,
        "user_status": userStatus,
        "created_date": createdDate,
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
