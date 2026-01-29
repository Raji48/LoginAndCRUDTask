import 'package:flutter/material.dart';
import 'package:myapp/core/theme/app_colors.dart';

OutlineInputBorder enabledFieldBorder = OutlineInputBorder(
  borderSide: const BorderSide(color: AppColors.primaryLite),
  borderRadius: BorderRadius.circular(10),
);

OutlineInputBorder focusedFieldBorder = OutlineInputBorder(
  borderSide: const BorderSide(color: AppColors.primaryLite),
  borderRadius: BorderRadius.circular(10),
);

OutlineInputBorder errorFieldBorder = OutlineInputBorder(
  borderSide: const BorderSide(color: AppColors.error),
  borderRadius: BorderRadius.circular(10),
);

class Validators {
  static String? validateEmail(String? value) {
    String pattern =
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+(\.[a-zA-Z0-9-]+)*(\.[a-zA-Z]{2,})$";
    RegExp regExp = RegExp(pattern);
    if (value == null || value.isEmpty) {
      return 'Please Enter Email ID';
    } else {
      if (!regExp.hasMatch(value)) {
        return 'Enter valid Email ID';
      } else {
        return null;
      }
    }
  }

  // validate password  it must have 8 characters
  // including 1 number, special
  // character, capital letter.
  static String? validatePassword(String? value) {
    RegExp regExp = RegExp(
      r'''^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?\d)(?=.*?[!"#$%&'()*+,-./:;<=>?@[\]^_`{|}~]).{8,}$''',
    );

    if (value == null || value.isEmpty) {
      return "Please Enter Password";
    } else if (!regExp.hasMatch(value)) {
      return "Enter Valid Password";
    }
    return null;
  }
}
