import 'package:dio/dio.dart';
import '../model/movie_model.dart';

class MovieService {
  final Dio dio;

  MovieService(this.dio);

  Future<movieModel?> callMovieApi({int page = 1}) async {
    try {
      final response = await dio.get(
        'https://api.themoviedb.org/3/trending/all/day',
        queryParameters: {
          'language': 'en-US',
          'page': page,
        },
      );

      return movieModel.fromJson(response.data);
    } catch (e) {
      print('Error calling movie API: $e');
      return null;
    }
  }
}
