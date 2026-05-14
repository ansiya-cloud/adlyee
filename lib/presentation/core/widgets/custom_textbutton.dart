import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';

class CustomTextbutton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? color;
  final double fontSize;
 
  const CustomTextbutton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.fontSize = 14,
  });
 
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        label,
        style: TextStyle(decoration: TextDecoration.underline,
          color: color ?? ColorResources.textbutton,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
 