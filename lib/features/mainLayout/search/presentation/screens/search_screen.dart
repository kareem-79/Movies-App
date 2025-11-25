import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/resources/assets_manager.dart';
import 'package:movies/core/resources/colors_manager.dart';
import 'package:movies/features/mainLayout/home/presentation/movies_list_view_model/movies_list_veiw_model.dart';
import 'package:movies/features/mainLayout/home/presentation/widgets/movie_item.dart';

class MoviesSearchScreen extends StatefulWidget {
  const MoviesSearchScreen({super.key});

  @override
  State<MoviesSearchScreen> createState() => _MoviesSearchScreenState();
}

class _MoviesSearchScreenState extends State<MoviesSearchScreen> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                cursorColor: ColorsManager.white,
                style: GoogleFonts.roboto(
                  fontSize: 20.sp,
                  color: ColorsManager.white,
                ),
                decoration: InputDecoration(
                  hintText: "Search…",
                  prefixIcon: Image.asset(ImageAssets.searchIcon),
                  filled: true,
                  fillColor: ColorsManager.gray,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  query = value;
                  if (value.isNotEmpty) {
                    context.read<MoviesListViewModel>().searchMovies(value);
                  }
                },
                onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
              ),
            ),

            Expanded(
              child: BlocBuilder<MoviesListViewModel, MoviesListState>(
                builder: (context, state) {
                  if (state is MoviesSearchLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.white,
                      ),
                    );
                  }

                  if (state is MoviesSearchLoadedSuccessfully) {
                    final movies = state.movies;

                    if (movies.isEmpty) {
                      return Center(
                        child: Text(
                          "No movies found",
                          style: GoogleFonts.roboto(
                            fontSize: 18.sp,
                            color: ColorsManager.white,
                          ),
                        ),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10.h,
                          crossAxisSpacing: 10.w,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          final movie = movies[index];
                          return MovieItem(movie: movie);
                        },
                      ),
                    );
                  }

                  if (state is MoviesSearchError) {
                    return Center(
                      child: Text(
                        state.errorMessage,
                        style: TextStyle(color: ColorsManager.white),
                      ),
                    );
                  }

                  return Center(
                    child: Text(
                      "Start typing to search…",
                      style: TextStyle(color: ColorsManager.gray),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
