import 'dart:ui';
import 'package:flutter/material.dart';

abstract class AppColors{
  static const Color orange =Color(0xFFEE403D);
  static const Color white=   Colors.white;
}


abstract class AppFonts{
  static const TextStyle appBar24b=TextStyle(
    color: AppColors.white,
    fontSize: 24,
    fontWeight: .bold
  );

  static const TextStyle button20s=TextStyle(
      color: AppColors.white,
      fontSize: 20,
      fontWeight: .w500
  );

  static const TextStyle body16=TextStyle(
      color: AppColors.white,
      fontSize: 16,
      fontWeight: .w300
  );
}