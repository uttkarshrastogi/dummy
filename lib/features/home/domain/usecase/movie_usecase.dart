import '../../data/model/movie_model.dart';
import '../repository/movie_repository.dart';

class GetTrendingMovies {
  final MovieRepository repository;

  GetTrendingMovies(this.repository);

  Future<List<Results>> call() async {
    return await repository.getTrendingMovies();
  }
}