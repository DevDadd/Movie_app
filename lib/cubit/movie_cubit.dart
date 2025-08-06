import 'package:bloc/bloc.dart';
import 'package:logger/web.dart';
import 'package:movie_app/cubit/movie_state.dart';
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
}
