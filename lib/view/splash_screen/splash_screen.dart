import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:test_ecomoerce/utils/appConfig.dart';
import 'package:get/get.dart';
import 'package:test_ecomoerce/view/welcomeScreen/welcome_scree.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();

}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // TODO: implement initState
    Timer(Duration(seconds: 3),(){
      Get.offAll(()=> const WelcomeScree());
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColor.primaryColor,
        child: Center(
          child: Text(
            AppConfig.appNamw,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
