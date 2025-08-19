import 'dart:ffi';

import 'package:bloc/bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:logger/web.dart';
import 'package:movie_app/core/contains.dart';
import 'package:movie_app/cubit/movie_state.dart';
import 'package:movie_app/models/movie_theme.dart';
import 'package:movie_app/services/movie_services.dart';

class MovieCubit extends HydratedCubit<MovieState> {
  MovieCubit() : super(MovieState());
  final Logger logger = Logger();

  Future<void> getMovies() async {
    try {
      final response = await MovieServices.getMovies();
      emit(state.copyWith(moviesList: response));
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
    } catch (e) {
      logger.e(e);
    }
  }

  Future<void> getMoviesSerie() async {
    try {
      final response = await MovieServices.getMoviesByTheme(
        Contains.SERIES_MOVIES,
      );
      emit(state.copyWith(movieserie: response));
    } catch (e) {
      logger.e(e);
    }
  }

  Future<void> getMoviesByDetail(String slug) async {
    try {
      final response = await MovieServices.getMoviesByDetail(slug);
      emit(state.copyWith(movieEpisode: response));
    } catch (e) {
      logger.e(e);
    }
  }

  Future<void> getMoviesBySearch(String keyword) async {
    try {
      final response = await MovieServices.getMoviesBySearch(keyword);
      emit(state.copyWith(movieSearch: response));
    } catch (e) {
      logger.e(e);
    }
  }

  void addHistory(Item item) {
    emit(state.copyWith(history: [...state.history, item]));
  }

  List<Item> getHistory() {
    return List<Item>.from(state.history);
  }

  @override
  MovieState? fromJson(Map<String, dynamic> json) {
    // TODO: implement fromJson
    try {
      return MovieState.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(MovieState state) {
    // TODO: implement toJson
    try {
      return state.toJson();
    } catch (_) {
      return null;
    }
  }
}
