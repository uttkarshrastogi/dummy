import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecase/movie_usecase.dart';
import 'movie_event.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final GetTrendingMovies getTrendingMovies;

  MovieBloc(this.getTrendingMovies) : super(MovieInitial()) {
    on<FetchTrendingMovies>((event, emit) async {
      emit(MovieLoading());
      try {
        final movies = await getTrendingMovies.call();
        emit(MovieLoaded(movies));
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
  }
}
