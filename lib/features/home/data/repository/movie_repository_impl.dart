import '../../domain/repository/movie_repository.dart';
import '../model/movie_model.dart';
import '../service/movie_service.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieService remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Results>> getTrendingMovies() async {
    final resultModels = await remoteDataSource.callMovieApi();
    return resultModels!.results!;
  }
}
