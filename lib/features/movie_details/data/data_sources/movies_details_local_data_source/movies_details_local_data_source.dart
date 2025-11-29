import 'dart:convert';
import 'package:movies/core/resources/constant_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../mainLayout/home/data/models/movie.dart';
import '../local_data_source/local_data_source.dart';

class MovieSaveLocalDataSource implements MovieSaveDataSource {
  final SharedPreferences prefs;

  MovieSaveLocalDataSource({required this.prefs});

  @override
  Future<void> saveMovie(Movie movie) async {
    List<String> savedList = prefs.getStringList(ConstantManager.savedMoviesKey) ?? [];
    savedList.add(jsonEncode(movie.toJson()));
    await prefs.setStringList(ConstantManager.savedMoviesKey, savedList);
  }

  @override
  Future<List<Movie>> getSavedMovies() async {
    List<String> savedList = prefs.getStringList(ConstantManager.savedMoviesKey) ?? [];
    return savedList
        .map((jsonStr) => Movie.fromJson(jsonDecode(jsonStr)))
        .toList();
  }

  @override
  Future<void> removeMovie(int movieId) async {
    List<String> savedList = prefs.getStringList(ConstantManager.savedMoviesKey) ?? [];
    savedList.removeWhere((movieJson) {
      final movie = Movie.fromJson(jsonDecode(movieJson));
      return movie.id == movieId;
    });
    await prefs.setStringList(ConstantManager.savedMoviesKey, savedList);
  }
}
