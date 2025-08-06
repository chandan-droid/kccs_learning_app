import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:kccs_learning_app/commons/routes.dart';
import 'package:kccs_learning_app/providers/auth_controller.dart';
import 'package:kccs_learning_app/providers/category_provider.dart';
import 'package:kccs_learning_app/providers/search_query_provider.dart';
import 'package:kccs_learning_app/providers/subject_provider.dart';
import 'package:kccs_learning_app/providers/user_controller.dart';
import 'package:kccs_learning_app/providers/video_provider.dart';
import 'package:kccs_learning_app/screens/auth/log_in_screen.dart';
import 'package:kccs_learning_app/screens/tab_pages/home_tab.dart';
import 'package:kccs_learning_app/tab_layout.dart';
import 'package:provider/provider.dart';

import 'commons/colors.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => VideoProvider()),
        ChangeNotifierProvider(create: (_) => SubjectProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => SearchQueryProvider()),
      ],
      child: MyApp(),
    ),
  );
  Get.put(UserController());
  Get.put(AuthController());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashWrapper(),
      routes: appRoutes,
    );
  }
}







class SplashWrapper extends StatelessWidget {
  const SplashWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Obx(() {
      // Show loading while checking auth state
      if (authController.firebaseUser.value == null) {
        return const LoginPage(); // <- replace with your actual login page
      } else {
        return const HomeTabPage(); // User is logged in
      }
    });
  }
}

