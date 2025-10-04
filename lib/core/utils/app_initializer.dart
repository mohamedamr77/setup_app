import 'package:clarity_flutter/clarity_flutter.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../di/di.dart';
import 'bloc_observer.dart';
import 'constant/app_box.dart';

class AppInitializer {
  static late ClarityConfig clarityConfig;

  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Initialize dependencies
    configureDependencies();
    // await  dotenv.load(fileName: ".env");
    await Future.wait([
      _initializeHive(),
      // _initializeAdjust(),
      // _initializeFirebase(),
      EasyLocalization.ensureInitialized(),
    ]);
    Bloc.observer = BlocObserverService();
    // Init Microsoft Clarity
    await _initializeClarity();
  }

  // static Future<void> _initializeFirebase() async {
  //   await Firebase.initializeApp(
  //     options: DefaultFirebaseOptions.currentPlatform,
  //   );
  //   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  //
  //   PlatformDispatcher.instance.onError = (error, stack) {
  //     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //     return true;
  //   };
  // }

  static Future<void> _initializeHive() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(BoxApp.kThemeBox),
      Hive.openBox(BoxApp.kAuthBox),
    ]);
  }

  static Future<void> _initializeClarity() async {
    clarityConfig = ClarityConfig(projectId: "32", logLevel: LogLevel.None);
  }

  // static Future<void> _initializeAdjust() async {
  //   AdjustConfig config = AdjustConfig(
  //     'uvt7xtnd1ips',
  //     AdjustEnvironment.production,
  //   );
  //   Adjust.initSdk(config);
  // }


  // static Future<void> _setupDeepLinks() async {
  //   final appLinks = AppLinks();
  //   final deepLinkHandler = DeepLinkHandler();
  //
  //   // Android
  //   appLinks.uriLinkStream.listen(deepLinkHandler.handleLink);
  //
  //   // iOS
  //   Future.delayed(const Duration(milliseconds: 500), () async {
  //     final uri = await appLinks.getInitialLink();
  //     if (uri != null) {
  //       deepLinkHandler.handleLink(uri);
  //     }
  //   });
  // }
}