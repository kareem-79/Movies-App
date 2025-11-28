import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/resources/colors_manager.dart';
import 'package:movies/core/widget/custom_elevated_button.dart';

class PageWidget extends StatelessWidget {
  const PageWidget({
    super.key,
    required this.text1,
    required this.text2,
    required this.image,
    this.onNext,
    this.onBack,
    this.onFinish,
  });

  final String text1;
  final String text2;
  final String image;

  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onFinish;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Flexible(
          flex: 3,
          child: SizedBox(
            width: double.infinity,
            child: Image.asset(image, fit: BoxFit.cover),
          ),
        ),
        Flexible(
          flex: 1,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                  topRight: Radius.circular(40.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    text1,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 24.sp,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    text2,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20.sp,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomElevatedButton(
                    backgroundColor: ColorsManager.yellow,
                    text: onFinish != null ? "Finish" : "Next",
                    onPressed: onNext ?? onFinish,
                    fontsColor: ColorsManager.black,
                  ),
                  const SizedBox(height: 16),
                  if (onBack != null)
                    CustomElevatedButton(
                      backgroundColor: Colors.transparent,
                      text: "Back",
                      fontsColor: ColorsManager.yellow,
                      borderSideColor: ColorsManager.yellow,
                      onPressed: onBack,
                    ),
                  if (onBack != null) SizedBox(width: 12),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
