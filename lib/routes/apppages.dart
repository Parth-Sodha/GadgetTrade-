import 'package:gadge_trade_plus/pages/Accessories/accessories_view.dart';
import 'package:gadge_trade_plus/pages/Accessories/accessoriese_binding.dart';
import 'package:gadge_trade_plus/pages/about_us/about_us_binding.dart';
import 'package:gadge_trade_plus/pages/about_us/about_us_view.dart';
import 'package:gadge_trade_plus/pages/accessories_details/accessories_details_binding.dart';
import 'package:gadge_trade_plus/pages/accessories_details/accessories_details_view.dart';
import 'package:gadge_trade_plus/pages/accessories_list/accessories_list_binding.dart';
import 'package:gadge_trade_plus/pages/accessories_list/accessories_list_view.dart';
import 'package:gadge_trade_plus/pages/brand_all/brand_all_binding.dart';
import 'package:gadge_trade_plus/pages/brand_all/brand_all_view.dart';
import 'package:gadge_trade_plus/pages/home/home_binding.dart';
import 'package:gadge_trade_plus/pages/home/home_screen_view.dart';
import 'package:gadge_trade_plus/pages/inquiry/inquiry_binding.dart';
import 'package:gadge_trade_plus/pages/inquiry/inquiry_view.dart';
import 'package:gadge_trade_plus/pages/login/login_binding.dart';
import 'package:gadge_trade_plus/pages/login/login_view.dart';
import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_binding.dart';
import 'package:gadge_trade_plus/pages/mobile_details/mobile_details_view.dart';
import 'package:gadge_trade_plus/pages/model/model_binding.dart';
import 'package:gadge_trade_plus/pages/model/model_view.dart';
import 'package:gadge_trade_plus/pages/newly_added_all/newly_added_all_binding.dart';
import 'package:gadge_trade_plus/pages/newly_added_all/newly_added_all_view.dart';
import 'package:gadge_trade_plus/pages/notification/notification_binding.dart';
import 'package:gadge_trade_plus/pages/notification/notification_view.dart';
import 'package:gadge_trade_plus/pages/offers/offers_binding.dart';
import 'package:gadge_trade_plus/pages/offers/offers_view.dart';
import 'package:gadge_trade_plus/pages/otp/otp_binding.dart';
import 'package:gadge_trade_plus/pages/otp/otp_view.dart';
import 'package:gadge_trade_plus/pages/privacy_policy/privacy_policy_binding.dart';
import 'package:gadge_trade_plus/pages/privacy_policy/privacy_policy_view.dart';
import 'package:gadge_trade_plus/pages/profile/profile_binding.dart';
import 'package:gadge_trade_plus/pages/profile/profile_view.dart';
import 'package:gadge_trade_plus/pages/search/search_binding.dart';
import 'package:gadge_trade_plus/pages/search/search_view.dart';
import 'package:gadge_trade_plus/pages/services/services_binding.dart';
import 'package:gadge_trade_plus/pages/services/services_view.dart';
import 'package:gadge_trade_plus/pages/services_details/services_details_binding.dart';
import 'package:gadge_trade_plus/pages/services_details/services_details_view.dart';
import 'package:gadge_trade_plus/pages/shop_details/shop_details_binding.dart';
import 'package:gadge_trade_plus/pages/shop_details/shop_details_view.dart';
import 'package:gadge_trade_plus/pages/signup/signup_binding.dart';
import 'package:gadge_trade_plus/pages/signup/signup_view.dart';
import 'package:gadge_trade_plus/pages/splash/splash_binding.dart';
import 'package:gadge_trade_plus/pages/splash/splash_screen_view.dart';
import 'package:gadge_trade_plus/pages/top_services_all/top_services_binding.dart';
import 'package:gadge_trade_plus/pages/top_services_all/top_services_view.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/top_vendor_all_binding.dart';
import 'package:gadge_trade_plus/pages/top_vendor_all/top_vendor_all_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class Routes {
  static const splash = "/splash";
  static const login = "/login";
  static const homePage = "/homepage";
  static const newlyAddedAll = "/newlyAddedAll";
  static const topVendorAll = "/topVendorAll";
  static const topServicesAll = "/topServicesAll";
  static const search = "/search";
  static const offers = "/offers";
  static const notification = "/notification";
  static const profile = "/profile";
  static const model = "/model";
  static const brand = "/brand";
  static const mobileDetails = "/mobileDetails";
  static const shopDetails = "/shopDetails";
  static const accessories = "/accessories";
  static const accessoriesList = "/accessoriesList";
  static const accessoriesDetails = "/accessoriesDetails";
  static const services = "/services";
  static const servicesDetails = "/servicesDetails";
  static const signup = "/signup";
  static const otp = "/otp";
  static const privacyPolicy = "/privacyPolicy";
  static const aboutUs = "/aboutUs";
  static const inquiry = "/inquiry";

  static final routes = [
    GetPage(name: splash, page: () => SplashScreen(), binding: SplashBinding()),
    GetPage(name: otp, page: () => OtpView(), binding: OtpBinding()),
    GetPage(name: signup, page: () => SignupView(), binding: SignupBinding()),
    GetPage(name: login, page: () => LoginView(), binding: LoginBinding()),
    GetPage(name: homePage, page: () => HomeScreen(), binding: HomeBinding()),
    GetPage(name: newlyAddedAll, page: () => NewlyAddedAllView(), binding: NewlyAddedAllBinding()),
    GetPage(name: topVendorAll, page: () => TopVendorAllView(), binding: TopVendorAllBinding()),
    GetPage(name: topServicesAll, page: () => TopServicesView(), binding: TopServicesBinding()),
    GetPage(name: search, page: () => SearchView(), binding: SearchBinding()),
    GetPage(name: offers, page: () => OffersView(), binding: OffersBinding()),
    GetPage(name: notification, page: () => NotificationView(), binding: NotificationBinding()),
    GetPage(name: profile, page: () => ProfileView(), binding: ProfileBinding()),
    GetPage(name: model, page: () => ModelAllView(), binding: ModelAllBinding()),
    GetPage(name: brand, page: () => BrandAllView(), binding: BrandAllBinding()),
    GetPage(name: mobileDetails, page: () => MobileDetailsView(), binding: MobileDetailsBinding()),
    GetPage(name: shopDetails, page: () => ShopDetailsView(), binding: ShopDetailsBinding()),
    GetPage(name: accessories, page: () => AccessoriesView(), binding: AccessorieseBinding()),
    GetPage(name: accessoriesList, page: () => AccessoriesListView(), binding: AccessoriesListBinding()),
    GetPage(name: accessoriesDetails, page: () => AccessoriesDetailsView(), binding: AccessoriesDetailsBinding()),
    GetPage(name: services, page: () => ServicesView(), binding: ServicesBinding()),
    GetPage(name: servicesDetails, page: () => ServicesDetailsView(), binding: ServicesDetailsBinding()),
    GetPage(name: privacyPolicy, page: () => PrivacyPolicyView(), binding: PrivacyPolicyBinding()),
    GetPage(name: aboutUs, page: () => AboutUsView(), binding: AboutUsBinding()),
    GetPage(name: inquiry, page: () => InquiryView(), binding: InquiryBinding()),
  ];
}
