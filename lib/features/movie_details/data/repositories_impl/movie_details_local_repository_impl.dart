import 'package:movies/features/movie_details/repositories_interface/movies_details_local_repository_interface.dart';

import '../../../mainLayout/home/data/models/movie.dart';
import '../data_sources/local_data_source/local_data_source.dart';

class MovieSaveRepositoryImpl implements MoviesDetailsLocalRepositoryInterface {
  final MovieSaveDataSource dataSource;

  MovieSaveRepositoryImpl({required this.dataSource});

  @override
  Future<void> saveMovie(Movie movie) {
    return dataSource.saveMovie(movie);
  }

  @override
  Future<List<Movie>> getSavedMovies() {
    return dataSource.getSavedMovies();
  }

  @override
  Future<void> removeMovie(int movieId) {
    return dataSource.removeMovie(movieId);
  }
}
