import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{

  RxInt selectedIndex = RxInt(0);
  RxString selectedSIze = RxString('');


  final user = FirebaseAuth.instance.currentUser?.email;

  addToCart(QueryDocumentSnapshot item){

    FirebaseFirestore.instance.collection('cart').doc(user).collection(user!).add({

      'email':user,
      'id':item.id,
      'name':item['name'],
      'image':item['image'],
      'price':item['price'],
      'quantity': 1

    }).then((value){
      Get.snackbar('Success', 'Product Successfully added to cart',colorText: Colors.white);
    });
  }
}