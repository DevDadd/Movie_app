import 'package:dio/dio.dart';
import 'package:logger/web.dart';
import 'package:movie_app/core/contains.dart';
import 'package:movie_app/models/movie_episode.dart';
import 'package:movie_app/models/movie_list.dart';
import 'package:movie_app/models/movie_search.dart';
import 'package:movie_app/models/movie_theme.dart';

class MovieServices {
  MovieServices._();

  static final Logger logger = Logger();

  static final Dio dio = Dio(
    BaseOptions(baseUrl: Contains.baseUrl, contentType: 'application/json'),
  );

  static Future<MoviesList> getMovies() async {
    try {
      final response = await dio.get(
        'danh-sach/phim-moi-cap-nhat',
        queryParameters: {'page': 1},
      );
      return MoviesList.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      throw Exception('Đã có lỗi xảy ra!');
    }
  }

  static Future<MovieData> getMoviesByTheme(String endpoint) async {
    try {
      final response = await dio.get(endpoint);
      return MovieData.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      throw Exception("Error Occured");
    }
  }

  static Future<MovieEpisode> getMoviesByDetail(String slug) async {
    try {
      final response = await dio.get('/phim/$slug');
      return MovieEpisode.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      throw Exception("Get Detailed Occured");
    }
  }

  static Future<MovieSearch> getMoviesBySearch(String keyword) async {
    try {
      final response = await dio.get(
        '/v1/api/tim-kiem',
        queryParameters: {'keyword': keyword},
      );
      return MovieSearch.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      throw Exception("Searched Failed");
    }
  }
}
