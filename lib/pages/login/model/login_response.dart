import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  bool? status;
  String? message;
  UserDetail? userDetail;
  List<String>? errors;
  String? token;

  LoginResponse({
    this.status,
    this.message,
    this.errors,
    this.userDetail,
    this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        errors: json["errors"] == null ? [] : List<String>.from(json["errors"]!.map((x) => x)),
        userDetail: json["user_detail"] == null ? null : UserDetail.fromJson(json["user_detail"]),
        token: json["token"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "errors": errors == null ? [] : List<dynamic>.from(errors!.map((x) => x)),
        "user_detail": userDetail?.toJson(),
        "token": token,
      };
}

class UserDetail {
  int? userId;
  String? userName;
  String? shopName;
  String? banner;
  String? logo;
  String? userMobile2;
  String? userEmail2;
  String? description;
  String? timingJson;
  String? website;
  String? userEmail;
  String? userMobile;
  String? actualPassword;
  String? userProfile;
  String? address;
  String? latitude;
  String? longitude;
  String? token;
  String? userType;
  String? pincode;
  int? rating;
  String? plateform;
  String? deviceInfo;
  String? deviceId;
  String? lastOtp;
  int? appVersion;
  int? userStatus;
  String? createdDate;

  UserDetail({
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

  factory UserDetail.fromJson(Map<String, dynamic> json) => UserDetail(
        userId: json["user_id"] ?? 0,
        userName: json["user_name"] ?? "",
        shopName: json["shop_name"] ?? "",
        banner: json["banner"] ?? "",
        logo: json["logo"] ?? "",
        userMobile2: json["user_mobile_2"] ?? "",
        userEmail2: json["user_email_2"] ?? "",
        description: json["description"] ?? "",
        timingJson: json["timing_json"] ?? "",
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
        rating: json["rating"] ?? 0.0,
        plateform: json["plateform"] ?? "",
        deviceInfo: json["device_info"] ?? "",
        deviceId: json["device_id"] ?? "",
        lastOtp: json["last_otp"] ?? "",
        appVersion: json["app_version"] ?? 0,
        userStatus: json["user_status"] ?? 0,
        createdDate: json["created_date"] ?? "",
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
        "timing_json": timingJson,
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
