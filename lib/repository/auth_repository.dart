import 'dart:io';

import 'package:gadge_trade_plus/api_service/common_response.dart';
import 'package:gadge_trade_plus/pages/Accessories/model/accessories_category_response.dart';
import 'package:gadge_trade_plus/pages/home/model/company_response.dart';
import 'package:gadge_trade_plus/pages/home/model/home_response.dart';
import 'package:gadge_trade_plus/pages/login/model/login_response.dart';
import 'package:gadge_trade_plus/pages/offers/model/offers_response.dart';
import 'package:gadge_trade_plus/pages/shop_details/model/shop_details_response.dart';
import 'package:gadge_trade_plus/pages/signup/model/signup_response_model.dart';
import 'package:gadge_trade_plus/pages/top_services_all/model/top_service_response.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/model/top_vendor_response.dart';

import '../pages/newly_added_all/model/product_response.dart';

abstract class AuthRepository {
  Future<SignupResponse> doSignup({String? userName, String? mobileNumber, String? email, String? password,File? profile});

  Future<LoginResponse> doLogin({String? mobile, String? password});

  Future<HomeResponse> getHome();

  Future<CompanyResponse> getCompany();

  Future<OffersResponse> getOffers();

  Future<CommonResponse> logout();

  Future<TopServicesResponse> getServices();

  Future<TopVendorResponse> getVendors();

  Future<ProductResponse> getProducts({int? companyId, int? modelId, int? catId,int? isOld});

  Future<ShopDetailsResponse> getShopDetails({int? userId});

  Future<AccessoriesCategoryResponse> getAccessoriesCategory();
}
