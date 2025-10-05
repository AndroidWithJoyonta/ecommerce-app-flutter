import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/appColor.dart';

class CustomTitleSubtite extends StatelessWidget {

  final String title;
  final String subTitle;
  const CustomTitleSubtite({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold,
            color: AppColor.primaryColor,

          ),
        ),

        const SizedBox(height: 10,),

        Text(
          subTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black.withOpacity(.6),

          ),
        ),
      ],
    );
  }
}
