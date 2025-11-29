import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/resources/assets_manager.dart';
import 'package:movies/core/resources/colors_manager.dart';
import 'package:movies/features/mainLayout/home/data/models/movie.dart';

import 'package:provider/provider.dart';

import '../view_movies_details_model/view_movies_details_model.dart';

class MovieDetailsHeader extends StatefulWidget {
  const MovieDetailsHeader({super.key, required this.movie});

  final Movie movie;

  @override
  State<MovieDetailsHeader> createState() => _MovieDetailsHeaderState();
}

class _MovieDetailsHeaderState extends State<MovieDetailsHeader> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     fetchData(widget.movie);
  //   });
  // }
  //
  // fetchData(Movie movie) async {
  //   await context.read<ViewMoviesDetailsModel>().toggleSave(movie);
  // }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 645.h,
          width: double.infinity,
          child: Image.network(
            widget.movie.largeCoverImage ?? "",
            fit: BoxFit.cover,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                ColorsManager.black.withOpacity(.20),
                ColorsManager.black,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(26.0),
          child: Align(
            alignment: Alignment.topRight,
            child: IconButton(
              padding: EdgeInsets.all(8),
              onPressed: () {
                //context.read<ViewMoviesDetailsModel>().toggleSave(widget.movie);
              },
              icon: ImageIcon(
                AssetImage(ImageAssets.save),
                color: ColorsManager.white,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(26.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              padding: EdgeInsets.all(8),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios, size: 29.sp),
              color: ColorsManager.white,
            ),
          ),
        ),
        Center(
          child: SizedBox(
            height: 766.h,
            child: Column(
              children: [
                Spacer(flex: 2),
                Image.asset(ImageAssets.moviePlayer, scale: 1.3),
                Spacer(flex: 2),
                Expanded(
                  child: Text(
                    widget.movie.title ?? "",
                    style: GoogleFonts.roboto(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.white,
                    ),
                  ),
                ),
                Text(
                  widget.movie.year.toString(),
                  style: GoogleFonts.roboto(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.gray2,
                  ),
                  softWrap: true,
                ),
                Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
