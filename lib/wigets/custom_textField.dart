import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/appColor.dart';

class CustomTextfield extends StatelessWidget {
  final String hint;
  final bool? obscureText;
  final bool? isRequired;

  final void Function(String)? onChange;

  const CustomTextfield({
    super.key,
    required this.hint,
    this.obscureText,
    this.isRequired,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText ?? false,
      onChanged: onChange,
      validator: isRequired == true
          ? (String? value) {
              if (value == null || value.isEmpty) {
                return "This Field Is Required";
              }

              return null;
            }
          : null,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColor.fieldBackground,

        hintText: hint,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}
