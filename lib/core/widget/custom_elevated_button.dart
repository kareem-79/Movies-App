import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? fontsColor;
  final Color? borderSideColor;
  final String text;
  final void Function()? onPressed;

  const CustomElevatedButton({
    super.key,
    required this.backgroundColor,
    required this.text,
    this.onPressed,
    required this.fontsColor,
    this.borderSideColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: borderSideColor ?? Colors.transparent),
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(text, style: TextStyle(color: fontsColor, fontSize: 18)),
      ),
    );
  }
}
