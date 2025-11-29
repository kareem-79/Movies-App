import 'package:flutter/cupertino.dart';
import 'package:movies/features/mainLayout/home/data/models/movie.dart';
import 'package:movies/features/mainLayout/main_layout.dart';
import 'package:movies/features/movie_details/%20presentation/screens/movie_details.dart';
import 'package:movies/features/on_boarding/presentation/screens/explore_onBoarding.dart';

import '../../features/mainLayout/profile/presentation/screens/edit_profile.dart';
import '../../features/on_boarding/presentation/screens/on_boarding.dart';

abstract class RoutesManager {
  static const String mainLayout = "/mainLayout";
  static const String movieDetails = "/movieDetails";
  static const String editProfile = "/editProfile";
  static const String exploreOnBoarding = "/exploreOnBoarding";
  static const String onboarding = "/onboarding";

  static Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case mainLayout:
        {
          return CupertinoPageRoute(builder: (context) => MainLayout());
        }
      case movieDetails:
        {
          return CupertinoPageRoute(
            settings: settings,
            builder: (context) {
              final movie = ModalRoute.of(context)?.settings.arguments as Movie;
              return MovieDetails(selectedMovie: movie);
            },
          );
        }
      case editProfile:
        {
          return CupertinoPageRoute(
            builder: (context) =>
                const EditProfile(currentAvatar: 'avatar', currentName: 'name'),
          );
        }
        case exploreOnBoarding:
        {
          return CupertinoPageRoute(builder: (context) => ExploreOnboarding());
        }
        case onboarding:
        {
          return CupertinoPageRoute(builder: (context) => OnBoarding());
        }

    }
    return null;
  }
}
