import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/view/auth/login/login.dart';
import 'package:test_ecomoerce/view/cart/cart.dart';
import 'package:test_ecomoerce/view/details/details.dart';
import 'package:test_ecomoerce/view/home/home.dart';
import 'package:test_ecomoerce/view/splash_screen/splash_screen.dart';
import 'package:get/get.dart';
import 'package:test_ecomoerce/view/welcomeScreen/welcome_scree.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const WelcomeScree(),
    );
  }
}

