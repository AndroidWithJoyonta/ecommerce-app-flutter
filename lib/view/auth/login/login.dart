import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/controller/auth_controller.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:test_ecomoerce/view/auth/sign/sign.dart';
import 'package:test_ecomoerce/view/home/home.dart';
import 'package:test_ecomoerce/wigets/custom_button.dart';
import 'package:test_ecomoerce/wigets/custom_textField.dart';
import 'package:test_ecomoerce/wigets/custom_title_subtite.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final fromkey = GlobalKey<FormState>();
    final controller = Get.put(AuthController());

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: CustomTitleSubtite(
                      title: 'Discover Your Dream Job here',
                      subTitle:
                          'Explore all the existing job roles based on your interest and study major',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Form(
                key: fromkey,
                child: Column(
                  children: [
                    CustomTextfield(
                      hint: 'Email',
                      isRequired: true,
                      onChange: (email) {
                        controller.email.value = email;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextfield(
                      hint: 'Password',
                      obscureText: true,
                      isRequired: true,
                      onChange: (password) {
                        controller.password.value = password;
                      },
                    ),
                    const SizedBox(height: 20),

                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        'Forgot your password?',
                        style: TextStyle(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Column(
                children: [
                  Obx(
                    () => CustomButton(
                      isLoading: controller.isLoading.value,
                      text: 'Login',
                      onTap: () {
                        if (fromkey.currentState!.validate()) {
                          controller.login();
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: 'Create new account',
                    buttonColor: Colors.transparent,
                    textColor: Colors.black,
                  ),
                ],
              ),
              SizedBox(),
              SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
