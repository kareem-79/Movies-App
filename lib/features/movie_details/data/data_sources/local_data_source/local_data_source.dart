import '../../../../mainLayout/home/data/models/movie.dart';
abstract class MovieSaveDataSource {
  Future<void> saveMovie(Movie movie);
  Future<List<Movie>> getSavedMovies();
  Future<void> removeMovie(int movieId);
}
