import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../mainLayout/home/data/models/movie.dart';
import '../../repositories_interface/movies_details_local_repository_interface.dart';

import '../view_movies_details_model/view_movies_details_model.dart';
import '../widgets/movie_details_header.dart';

class MovieDetails extends StatelessWidget {
  final Movie selectedMovie;

  const MovieDetails({super.key, required this.selectedMovie});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ViewMoviesDetailsModel>(
      create: (_) => ViewMoviesDetailsModel(
        localRepository: context.read<MoviesDetailsLocalRepositoryInterface>(),
      )..checkIfSaved(selectedMovie),
      child: Scaffold(body: MovieDetailsHeader(movie: selectedMovie)),
    );
  }
}
