import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/resources/routes_manager.dart';

import '../../../../core/prefs_manager/prefs_manager.dart';
import '../../../../core/resources/assets_manager.dart';
import '../../../../core/resources/colors_manager.dart';
import '../../../../core/widget/custom_elevated_button.dart';

class ExploreOnboarding extends StatelessWidget {
  const ExploreOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(ImageAssets.onBoarding1),fit: BoxFit.cover),
          ),
        ),
        Padding(
          padding:  EdgeInsets.all(16.0.sp),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Find Your Next Favorite Movie Here",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(height: 20.h),
              Text(
                "Get access to a huge library of movies to suit all tastes. You will surely like it.",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 20.h),
              CustomElevatedButton(
                onPressed: () {
                  PrefsManager.saveEntering();
                  Navigator.pushReplacementNamed(
                    context,
                    RoutesManager.onboarding,
                  );
                },
                backgroundColor: ColorsManager.yellow,
                text: "Explore Now",
                fontsColor: ColorsManager.black,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
