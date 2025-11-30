import 'dart:ffi';

import 'package:flutter/material.dart';

class CalcScreenWidget extends StatelessWidget {
  final String text;
  final Function()? onTap;
  final Color? color;
  final Color? textColor;
  final double? width;

  const CalcScreenWidget({super.key, required this.text, this.onTap, this.color, this.textColor, this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 90,
        height: 90,
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
            boxShadow: [BoxShadow(
              color: Colors.grey,
              offset: Offset(0, 0),
              blurRadius: 20,
            )],
            color: color ?? Colors.white,
            borderRadius: BorderRadius.circular(24)
        ),
        child: Center(child: Text(text, style: TextStyle(fontSize: 26, color: textColor != null ? Colors.white : Colors.black ))),
      ),
    );
  }
}
