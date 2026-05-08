import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gadge_trade_plus/api_service/dio_client.dart';
import 'package:gadge_trade_plus/constant/app_colors.dart';
import 'package:gadge_trade_plus/pages/splash/splash_binding.dart';
import 'package:gadge_trade_plus/routes/apppages.dart';
import 'package:gadge_trade_plus/utils/cubit/ConnectionCheckerCubit.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'common/wrap_screen_utils.dart';
import 'utils/cubit/internet_cubit.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


final sl = GetIt.instance;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initServices();
  runApp(const MyApp());
  // Bloc.observer = AppBlocObserver();
  configLoading();
}

initServices() async {
  await Get.putAsync<DioClient>(() => DioClient().init());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xFF000000),
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: null,
      statusBarColor: Colors.black,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MultiBlocProvider(
      providers: [
        BlocProvider<ConnectionCheckerCubit>(
          create: (_) => ConnectionCheckerCubit(
              internetConnectionChecker: InternetConnectionChecker()),
        ),
        BlocProvider<InternetCubit>(
          create: (context) => InternetCubit(connectivity: Connectivity()),
        ),
      ],
      child: FutureBuilder(
          future: sl.allReady(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return GetMaterialApp(
                title: 'GadgetTrade+',
                initialBinding: SplashBinding(),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                initialRoute: Routes.splash,
                getPages: Routes.routes,
                enableLog: true,
                debugShowCheckedModeBanner: false,
                theme: ThemeData(
                  bottomSheetTheme:
                  BottomSheetThemeData(
                      backgroundColor: Colors.black.withOpacity(0)),
                  visualDensity: VisualDensity.adaptivePlatformDensity,
                ),
                builder: (context, widget) {
                  EasyLoading.init();
                  final connectionState = context.watch<ConnectionCheckerCubit>().state;
                  widget = WrapScreenUtils(child: widget ?? const Offstage());
                  widget = EasyLoading.init()(context, widget);
                  return widget;
                },
              );
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          }
      ),
    );
  }
}


Future<void> openAndCloseLoadingDialog(bool isShowHide) async {
  if (Get.overlayContext != null) {
    if (isShowHide) {
      showDialog(
        context: Get.overlayContext!,
        barrierDismissible: false,
        builder: (_) =>
            WillPopScope(
              onWillPop: () async => false,
              child: const Center(
                child: SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
      );
    } else {
      Navigator.pop(Get.overlayContext!);
    }
  }
}

Future<bool> checkConnectivity() async {
  var connectivityResult = await (Connectivity().checkConnectivity());
  if (connectivityResult[0] == ConnectivityResult.none) {
    // awesomeTopSnackbar(Get.context!, "Please Check Internet Connection");
    return false;
  } else {
    return true;
  }
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 3000)
    ..indicatorType = EasyLoadingIndicatorType.circle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = colorWhite
    ..backgroundColor = primaryColor
    ..indicatorColor = colorWhite
    ..textColor = colorWhite
    ..maskColor = Colors.deepOrange.withOpacity(0.5)
    ..userInteractions = false
    ..dismissOnTap = false;
}

void removeFocus() {
  WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
}

