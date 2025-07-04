
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/home/data/repository/movie_repository_impl.dart';
import '../../features/home/data/service/movie_service.dart';
import '../../features/home/domain/repository/movie_repository.dart';
import '../../features/home/domain/usecase/movie_usecase.dart';
import '../../features/home/presentation/bloc/movie_bloc.dart';

final sl = GetIt.instance;

class Injector {
  static Future<void> init() async {
    /// External
    sl.registerLazySingleton<Dio>(() => Dio());

    /// Service
    sl.registerLazySingleton<MovieService>(
          () => MovieService(sl<Dio>()),
    );

    /// Repository
    sl.registerLazySingleton<MovieRepository>(
          () => MovieRepositoryImpl(sl<MovieService>()),
    );

    /// Usecase
    sl.registerLazySingleton<GetTrendingMovies>(
          () => GetTrendingMovies(sl<MovieRepository>()),
    );

    /// Bloc
    sl.registerFactory<MovieBloc>(
          () => MovieBloc(sl<GetTrendingMovies>()),
    );
  }
}
