import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? fontsColor;
  final String text;
  final void Function()? onPressed;

  const CustomElevatedButton({
    super.key,
    required this.backgroundColor,
    required this.text, this.onPressed,required this.fontsColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Text(text, style: TextStyle(color: fontsColor, fontSize: 18)),
    );
  }
}
