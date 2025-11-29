import 'package:flutter/material.dart';
import 'package:movies/core/resources/assets_manager.dart';
import 'package:movies/core/resources/routes_manager.dart';
import 'package:movies/features/on_boarding/presentation/widget/page_widget.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      "text1": "Discover Movies",
      "text2":
          "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
      "image": ImageAssets.onBoarding2,
      "showBack": false,
    },
    {
      "text1": "Explore All Genres",
      "text2": "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
      "image": ImageAssets.onBoarding3,
      "showBack": true,
    },
    {
      "text1": "Create Watch Lists",
      "text2":
          "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
      "image": ImageAssets.onBoarding4,
      "showBack": true,
    },
    {
      "text1": "Rate, Review, and Learn",
      "text2": "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
      "image": ImageAssets.onBoarding5,
      "showBack": true,
    },
    {
      "text1": "Start Watching Now",
      "text2": "",
      "image": ImageAssets.onBoarding6,
      "showBack": true,
      "isLast": true,
    },
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finish() {
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return PageWidget(
                text1: page["text1"],
                text2: page["text2"],
                image: page["image"],
                onBack: page["showBack"] == true ? _previousPage : null,
                onNext: _nextPage,
                onFinish: page["isLast"] == true ? _finish : null,
              );
            },
          ),
        ],
      ),
    );
  }
}
