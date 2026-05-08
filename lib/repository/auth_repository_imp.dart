import 'dart:io';

import 'package:dio/dio.dart';
import 'package:gadge_trade_plus/api_service/api_constant.dart';
import 'package:gadge_trade_plus/api_service/common_response.dart';
import 'package:gadge_trade_plus/api_service/dio_client.dart';
import 'package:gadge_trade_plus/enums/method_type.dart';
import 'package:gadge_trade_plus/pages/Accessories/model/accessories_category_response.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:gadge_trade_plus/pages/home/model/home_response.dart';
import 'package:gadge_trade_plus/pages/login/model/login_response.dart';
import 'package:gadge_trade_plus/pages/newly_added_all/model/product_response.dart';
import 'package:gadge_trade_plus/pages/offers/model/offers_response.dart';
import 'package:gadge_trade_plus/pages/shop_details/model/shop_details_response.dart';
import 'package:gadge_trade_plus/pages/signup/model/signup_response_model.dart';
import 'package:gadge_trade_plus/pages/top_services_all/model/top_service_response.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/model/top_vendor_response.dart';
import 'package:gadge_trade_plus/repository/auth_repository.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class AuthRepositoryImpl extends AuthRepository {
  late DioClient _dioClient;

  AuthRepositoryImpl() {
    _dioClient = Get.find();
  }

  @override
  Future<SignupResponse> doSignup({String? userName, String? mobileNumber, String? email, String? password, File? profile}) async {
/*    try {
      var jsonBody = {
        ApiConstant.paramUserName: userName ?? "",
        ApiConstant.paramUserMobile: mobileNumber ?? "",
        ApiConstant.paramUserEmail: email ?? "",
        ApiConstant.paramUserPassword: password ?? "",
      };
      var response = await _dioClient.request(ApiConstant.registerUser, MethodType.post, jsonBody);

      return SignupResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }*/
    try {
      var formData = FormData();
      formData.fields.add(MapEntry(ApiConstant.paramUserName, userName ?? ""));
      formData.fields.add(MapEntry(ApiConstant.paramUserMobile, mobileNumber ?? ""));
      formData.fields.add(MapEntry(ApiConstant.paramUserEmail, email ?? ""));
      formData.fields.add(MapEntry(ApiConstant.paramUserPassword, password ?? ""));

      if (profile != null && profile.path.isNotEmpty) {
        formData.files.add(MapEntry(
          ApiConstant.paramUserProfile,
          await MultipartFile.fromFile(profile.path, filename: 'profile.png'),
        ));
      }

      var response = await _dioClient.request(ApiConstant.registerUser, MethodType.post, formData);

      return SignupResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<LoginResponse> doLogin({String? mobile, String? password}) async {
    try {
      var jsonBody = {
        ApiConstant.paramUserMobile: mobile ?? "",
        ApiConstant.paramPassword: password ?? "",
      };
      var response = await _dioClient.request(ApiConstant.login, MethodType.post, jsonBody);

      return LoginResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<HomeResponse> getHome() async {
    try {
      var response = await _dioClient.request(ApiConstant.getHome, MethodType.post);

      return HomeResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CompanyResponse> getCompany() async {
    try {
      var response = await _dioClient.request(ApiConstant.getCompanies, MethodType.post);

      return CompanyResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OffersResponse> getOffers() async {
    try {
      var response = await _dioClient.request(ApiConstant.getOffers, MethodType.post);

      return OffersResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CommonResponse> logout() async {
    try {
      var response = await _dioClient.request(ApiConstant.logout, MethodType.get);

      return CommonResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TopServicesResponse> getServices() async {
    try {
      var response = await _dioClient.request(ApiConstant.getServices, MethodType.post);

      return TopServicesResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<TopVendorResponse> getVendors() async {
    try {
      var response = await _dioClient.request(ApiConstant.getVendor, MethodType.post);

      return TopVendorResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ProductResponse> getProducts({int? companyId, int? modelId, int? catId, int? isOld}) async {
    try {
      var jsonBody = {
        ApiConstant.paramCompanyId: companyId ?? 0,
        ApiConstant.paramModelId: modelId ?? 0,
        ApiConstant.paramCatId: catId ?? 0,
        ApiConstant.paramIsOld: isOld ?? 0,
      };

      var response = await _dioClient.request(ApiConstant.getProduct, MethodType.post, jsonBody);

      return ProductResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ShopDetailsResponse> getShopDetails({int? userId}) async {
    try {
      var jsonBody = {
        ApiConstant.paramUserId: userId ?? "",
      };

      var response = await _dioClient.request(ApiConstant.getShopDetails, MethodType.post, jsonBody);

      return ShopDetailsResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AccessoriesCategoryResponse> getAccessoriesCategory() async {
    try {
      var response = await _dioClient.request(ApiConstant.getAccessoriesCategory, MethodType.get);

      return AccessoriesCategoryResponse.fromJson(response!);
    } catch (e) {
      rethrow;
    }
  }
}
