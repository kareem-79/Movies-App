import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/resources/colors_manager.dart';

class ThemeManager {
  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorsManager.black,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      actionsIconTheme: IconThemeData(color: ColorsManager.yellow),
      iconTheme: IconThemeData(color: ColorsManager.yellow),
      elevation: 0,
      titleTextStyle: GoogleFonts.roboto(fontSize: 16.sp,color: ColorsManager.yellow)
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showSelectedLabels: false,
      showUnselectedLabels: false,
      backgroundColor: ColorsManager.gray,
      selectedItemColor: ColorsManager.yellow,
      unselectedItemColor: ColorsManager.white,
      type: BottomNavigationBarType.fixed,
    ),
    textTheme: TextTheme(
      bodyLarge: GoogleFonts.roboto(
        fontSize: 30.sp,
        fontWeight: FontWeight.bold,
        color: ColorsManager.white,
      ),
      bodyMedium: GoogleFonts.roboto(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        color: ColorsManager.white,
      ),
      bodySmall: GoogleFonts.roboto(
        fontSize: 20.sp,
        color: ColorsManager.black,
      ),
      headlineSmall: GoogleFonts.roboto(
        fontSize: 16,
        decoration: TextDecoration.underline,
        decorationColor: ColorsManager.white,
        color: Colors.white,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 16.sp,
        color: ColorsManager.white,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ColorsManager.gray,
      hoverColor: ColorsManager.gray,
        activeIndicatorBorder:BorderSide(color: ColorsManager.gray),
        hintStyle: GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: ColorsManager.white,
        ),
        prefixIconColor: ColorsManager.white,
        suffixIconColor: ColorsManager.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: ColorsManager.white),
        ), enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: Colors.transparent),
    ),
        focusColor: Colors.transparent,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color:Colors.transparent),
        )
    ),
  );
}
