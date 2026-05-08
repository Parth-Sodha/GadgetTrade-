import 'dart:convert';

TopVendorResponse topVendorResponseFromJson(String str) => TopVendorResponse.fromJson(json.decode(str));

String topVendorResponseToJson(TopVendorResponse data) => json.encode(data.toJson());

class TopVendorResponse {
  bool? status;
  String? message;
  List<AllVendor>? vendors;

  TopVendorResponse({
    this.status,
    this.message,
    this.vendors,
  });

  factory TopVendorResponse.fromJson(Map<String, dynamic> json) => TopVendorResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        vendors: json["vendors"] == null ? [] : List<AllVendor>.from(json["vendors"]!.map((x) => AllVendor.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "vendors": vendors == null ? [] : List<dynamic>.from(vendors!.map((x) => x.toJson())),
      };
}

class AllVendor {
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
  String? deviceInfo;
  dynamic deviceId;
  dynamic lastOtp;
  int? appVersion;
  int? userStatus;
  DateTime? createdDate;

  AllVendor({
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

  factory AllVendor.fromJson(Map<String, dynamic> json) => AllVendor(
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
        deviceId: json["device_id"] ?? 0,
        lastOtp: json["last_otp"] ?? 0,
        appVersion: json["app_version"] ?? 0,
        userStatus: json["user_status"] ?? 0,
        createdDate: json["created_date"] == null ? null : DateTime.parse(json["created_date"]),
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
        name: json["name"] ?? "",
        fromTime: json["from_time"] ?? "",
        toTime: json["to_time"] ?? "",
        status: json["status"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "from_time": fromTime,
        "to_time": toTime,
        "status": status,
      };
}
