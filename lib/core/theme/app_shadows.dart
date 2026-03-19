import 'package:flutter/material.dart';

class AppShadows {
  static const soft = [
    BoxShadow(color: Color(0x08000000), blurRadius: 18, offset: Offset(0, 8)),
  ];

  static const card = [
    BoxShadow(color: Color(0x08000000), blurRadius: 24, offset: Offset(0, 10)),
  ];

  static const floating = [
    BoxShadow(color: Color(0x14000000), blurRadius: 36, offset: Offset(0, 16)),
  ];
}
