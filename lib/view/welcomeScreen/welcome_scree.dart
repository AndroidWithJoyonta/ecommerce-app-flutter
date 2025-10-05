import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:test_ecomoerce/utils/appConfig.dart';
import 'package:test_ecomoerce/view/auth/login/login.dart';
import 'package:test_ecomoerce/view/auth/sign/sign.dart';
import 'package:test_ecomoerce/wigets/custom_button.dart';
import 'package:test_ecomoerce/wigets/custom_title_subtite.dart';
import 'package:get/get.dart';

class WelcomeScree extends StatelessWidget {
  const WelcomeScree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/welcome.png'),

            Column(
              children: [
                CustomTitleSubtite(


                  title: 'Create Account',
                  subTitle: 'Create an account so you can explore all the existing jobs',
                )
              ],
            ),

            const SizedBox(height: 40),

            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Login',
                    onTap: () => Get.to(() => Login()),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomButton(
                    onTap: () => Get.to(() => Sign()),
                    text: 'Register',
                    buttonColor: Colors.transparent,
                    textColor: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(),
          ],
        ),
      ),
    );
  }
}
