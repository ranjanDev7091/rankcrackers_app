import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/root/internacionalization.dart';
import 'package:rank_crackers/services/notifications.dart';
import 'package:rank_crackers/services/server_key.dart';
import 'app_route/app_pages.dart';
import 'constants/rs_c.dart';
import 'db/cache/app_preferences.dart';
import 'firebase_options.dart';


@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await AppPrefrence().init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  NotificationService notificationService = NotificationService();

 // @override
  // void initState() {
  //   super.initState();
  //   notificationService.requestPermission();
  //   notificationService.initLocalNotification(context);
  //   notificationService.initFirebase(context);
  //   notificationService.setupInteractMessage(context);
  //   notificationService.getToken();
  //   getServerKey.getServerKeyToken();
  // }

  @override
  void initState() {
    super.initState();
    notificationService.initLocalNotification(context);
    notificationService.initFirebase(context);
    notificationService.setupInteractMessage(context);

    getServerKey.getServerKeyToken();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // home: dashboard_view(),
        initialRoute: Routes.SPLASH,
        getPages: AppPages.routes,
        debugShowCheckedModeBanner: false,
        title: 'Rank Crackers',
        translations:RSLanguage(),
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
      builder: (context, child) {
        return SafeArea(
          top: false,
          bottom: true,
          child: child ?? const SizedBox(),
        );
      },
        theme: ThemeData(
            primarySwatch: Colors.blue,
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor:RSColor.cbtTeal
            ),
            scaffoldBackgroundColor: Colors.transparent,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
            )),

    );
  }
}

class RSLanguage extends Translations {
  @override
  Map<String , Map<String, String>> get keys => {
    'en_US' : {
      'email_hint' : 'Email' ,
      'internet_exception' : "We're unable tp show results.\nPlease check your data\nconenction." ,
      'general_exception' : "We're unable to process your request.\n Please try again" ,
      'welcome_back' : 'Welcome\nBack' ,
      'login' :'Login' ,
      'password_hint' :'Password' ,
    },
    'ur_PK' : {
      'email_hint' : 'asدسسدفاسف'
    },

  };

}