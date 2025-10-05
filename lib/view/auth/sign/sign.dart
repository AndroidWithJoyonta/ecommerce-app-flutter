import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/controller/auth_controller.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:test_ecomoerce/view/home/home.dart';
import 'package:test_ecomoerce/wigets/custom_button.dart';
import 'package:test_ecomoerce/wigets/custom_textField.dart';
import 'package:test_ecomoerce/wigets/custom_title_subtite.dart';
import 'package:get/get.dart';

class Sign extends StatelessWidget {
  const Sign({super.key});

  @override
  Widget build(BuildContext context) {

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
                      title: 'Create Account',
                      subTitle:
                          'Create an account so you can explore all the existing jobs',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Form(
                key: controller.fromKey,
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
                      onChange: (password) {
                        controller.password.value = password;
                      },
                      hint: 'Password',
                      obscureText: true,
                      isRequired: true,
                    ),
                    const SizedBox(height: 20),
                    CustomTextfield(
                      onChange: (cpassword) {
                        controller.confirm_password.value = cpassword;
                      },
                      hint: 'Confirm Password',
                      obscureText: true,
                      isRequired: true,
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
                      text: 'Sign up',
                      onTap: () {
                        controller.signup();
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: 'Already have an account',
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
