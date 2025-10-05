import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController{



  final user = FirebaseAuth.instance.currentUser!.email;

  increase(String doc) async{

   final item = await FirebaseFirestore.instance.collection('cart').doc(user).collection(user!).doc(doc).get();

    FirebaseFirestore.instance.collection('cart').doc(user).collection(user!).doc(doc).update({
      'quantity' : item.data()!['quantity']+1
    });


  }

  decrease(String doc) async{

    final item = await FirebaseFirestore.instance.collection('cart').doc(user).collection(user!).doc(doc).get();

    FirebaseFirestore.instance.collection('cart').doc(user).collection(user!).doc(doc).update({
      'quantity' : item.data()!['quantity']-1
    });


  }


}