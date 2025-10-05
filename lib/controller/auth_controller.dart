import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:test_ecomoerce/view/home/home.dart';

class AuthController extends GetxController {
  RxString email = RxString('');
  RxString password = RxString('');
  RxString confirm_password = RxString('');
  RxBool isLoading = RxBool(false);

  final fromKey = GlobalKey<FormState>();

  final auth = FirebaseAuth.instance;

  signup() async {
    if (fromKey.currentState!.validate()) {
      if (password.value != confirm_password.value) {
        Get.snackbar(
          "Invalied Password",
          "Password & Confirm Password doesn't matched",
        );
        return;
      }
    }
    isLoading.value = true;
    update();
    Get.offAll(() => Home());

    try {
      await auth
          .createUserWithEmailAndPassword(
            email: email.value,
            password: password.value,
          )
          .then((value) {
            isLoading.value = false;
            update();
             FirebaseFirestore.instance.collection('user').doc(email.value).set({
             "email": email.value,
               "password":password.value
             });
            if (value.user != null) {
              Get.to(() => const Home());
            }


          });


    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      update();
      Get.snackbar('Error', e.message ?? 'Something is wrong');
      print('Error is ${e.message}');
    }
  }

  login() async {
    isLoading.value = true;
    update();

    try {
      await auth
          .signInWithEmailAndPassword(
            email: email.value,
            password: password.value,
          )
          .then((value) {
            isLoading.value = false;
            update();
            Get.to(() => const Home());
          });
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      update();
      Get.snackbar('Error', e.message ?? 'Something is wrong');
      print('Error is ${e.message}');
    }
  }
}
