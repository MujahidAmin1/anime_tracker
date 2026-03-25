
import 'package:flutter/material.dart';

import '../core/mycolors.dart';

TextStyle kTextStyle ({double fontSize = 15, isBold = false, fontColor = AppColors.onPrimaryContainer}){
  return TextStyle(
    fontSize: fontSize,
    fontWeight: isBold == false ? FontWeight.normal : FontWeight.bold,
    color: fontColor,

  );
}