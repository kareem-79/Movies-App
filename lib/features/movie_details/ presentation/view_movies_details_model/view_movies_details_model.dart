import 'package:flutter/material.dart';
import '../../../mainLayout/home/data/models/movie.dart';
import '../../repositories_interface/movies_details_local_repository_interface.dart';
class ViewMoviesDetailsModel extends ChangeNotifier {
  final MoviesDetailsLocalRepositoryInterface localRepository;

  ViewMoviesDetailsModel({required this.localRepository});

  bool _isSaved = false;
  bool get isSaved => _isSaved;
  Future<void> checkIfSaved(Movie movie) async {
    final savedMovies = await localRepository.getSavedMovies();
    _isSaved = savedMovies.any((m) => m.id == movie.id);
    notifyListeners();
  }

  Future<void> toggleSave(Movie movie) async {
    if (_isSaved) {
      await localRepository.removeMovie(movie.id ?? 0);
      _isSaved = false;
    } else {
      await localRepository.saveMovie(movie);
      _isSaved = true;
    }
    notifyListeners();
  }
}