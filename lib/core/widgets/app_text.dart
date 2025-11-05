import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.fontSize,
    this.color,
    this.height,
    this.fontWeight,
    this.fontFamily = "Poppins",
    this.maxLines,
    this.overflow,
  });
  final String text;
  final double? fontSize;
  final Color? color;
  final double? height;
  final int? maxLines;
  final TextOverflow? overflow;
  final String? fontFamily;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: fontSize?.sp,
        color: color,
        fontWeight: fontWeight ?? FontWeight.w400,
        height: height,
        fontFamily: fontFamily,

        overflow: overflow,
      ),
    );
  }
}
