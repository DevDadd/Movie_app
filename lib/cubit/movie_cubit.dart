import 'package:bloc/bloc.dart';
import 'package:logger/web.dart';
import 'package:movie_app/core/contains.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:movie_app/local/app_preferences.dart';
import 'package:movie_app/services/movie_services.dart';

class MovieCubit extends Cubit<MovieState> {
  MovieCubit() : super(MovieState());
  final Logger logger = Logger();

  Future<void> getMovies() async {
    try {
      final response = await MovieServices.getMovies();
      emit(state.copyWith(moviesList: response));
      logger.i(response.items.toString());
    } catch (e) {
      logger.e(e);
    }
  }

  Future<void> getMoviesSingle() async {
    try {
      final response = await MovieServices.getMoviesByTheme(
        Contains.SINGLE_MOVIES,
      );
      emit(state.copyWith(moviedetail: response));
      logger.i(response.data.items.toString());
    } catch (e) {
      logger.e(e);
    }
  }
}
