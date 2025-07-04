

import '../../data/model/movie_model.dart';

abstract class MovieState {}

/// initial state
class MovieInitial extends MovieState {}

/// loading state
class MovieLoading extends MovieState {}

/// loaded with list of movies
class MovieLoaded extends MovieState {
  final List<Results> movies;

  MovieLoaded(this.movies);
}

/// error state
class MovieError extends MovieState {
  final String message;

  MovieError(this.message);
}
