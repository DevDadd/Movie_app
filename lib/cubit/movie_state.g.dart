// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieStateCWProxy {
  MovieState moviesList(MoviesList? moviesList);

  MovieState moviedetail(MovieData? moviedetail);

  MovieState movieserie(MovieData? movieserie);

  MovieState movieEpisode(MovieEpisode? movieEpisode);

  MovieState movieSearch(MovieSearch? movieSearch);

  MovieState iconsList(List<IconData> iconsList);

  MovieState title(List<String> title);

  MovieState history(List<Item> history);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MovieState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MovieState(...).copyWith(id: 12, name: "My name")
  /// ````
  MovieState call({
    MoviesList? moviesList,
    MovieData? moviedetail,
    MovieData? movieserie,
    MovieEpisode? movieEpisode,
    MovieSearch? movieSearch,
    List<IconData> iconsList,
    List<String> title,
    List<Item> history,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMovieState.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMovieState.copyWith.fieldName(...)`
class _$MovieStateCWProxyImpl implements _$MovieStateCWProxy {
  const _$MovieStateCWProxyImpl(this._value);

  final MovieState _value;

  @override
  MovieState moviesList(MoviesList? moviesList) => this(moviesList: moviesList);

  @override
  MovieState moviedetail(MovieData? moviedetail) =>
      this(moviedetail: moviedetail);

  @override
  MovieState movieserie(MovieData? movieserie) => this(movieserie: movieserie);

  @override
  MovieState movieEpisode(MovieEpisode? movieEpisode) =>
      this(movieEpisode: movieEpisode);

  @override
  MovieState movieSearch(MovieSearch? movieSearch) =>
      this(movieSearch: movieSearch);

  @override
  MovieState iconsList(List<IconData> iconsList) => this(iconsList: iconsList);

  @override
  MovieState title(List<String> title) => this(title: title);

  @override
  MovieState history(List<Item> history) => this(history: history);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MovieState(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MovieState(...).copyWith(id: 12, name: "My name")
  /// ````
  MovieState call({
    Object? moviesList = const $CopyWithPlaceholder(),
    Object? moviedetail = const $CopyWithPlaceholder(),
    Object? movieserie = const $CopyWithPlaceholder(),
    Object? movieEpisode = const $CopyWithPlaceholder(),
    Object? movieSearch = const $CopyWithPlaceholder(),
    Object? iconsList = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? history = const $CopyWithPlaceholder(),
  }) {
    return MovieState(
      moviesList:
          moviesList == const $CopyWithPlaceholder()
              ? _value.moviesList
              // ignore: cast_nullable_to_non_nullable
              : moviesList as MoviesList?,
      moviedetail:
          moviedetail == const $CopyWithPlaceholder()
              ? _value.moviedetail
              // ignore: cast_nullable_to_non_nullable
              : moviedetail as MovieData?,
      movieserie:
          movieserie == const $CopyWithPlaceholder()
              ? _value.movieserie
              // ignore: cast_nullable_to_non_nullable
              : movieserie as MovieData?,
      movieEpisode:
          movieEpisode == const $CopyWithPlaceholder()
              ? _value.movieEpisode
              // ignore: cast_nullable_to_non_nullable
              : movieEpisode as MovieEpisode?,
      movieSearch:
          movieSearch == const $CopyWithPlaceholder()
              ? _value.movieSearch
              // ignore: cast_nullable_to_non_nullable
              : movieSearch as MovieSearch?,
      iconsList:
          iconsList == const $CopyWithPlaceholder()
              ? _value.iconsList
              // ignore: cast_nullable_to_non_nullable
              : iconsList as List<IconData>,
      title:
          title == const $CopyWithPlaceholder()
              ? _value.title
              // ignore: cast_nullable_to_non_nullable
              : title as List<String>,
      history:
          history == const $CopyWithPlaceholder()
              ? _value.history
              // ignore: cast_nullable_to_non_nullable
              : history as List<Item>,
    );
  }
}

extension $MovieStateCopyWith on MovieState {
  /// Returns a callable class that can be used as follows: `instanceOfMovieState.copyWith(...)` or like so:`instanceOfMovieState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieStateCWProxy get copyWith => _$MovieStateCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieState _$MovieStateFromJson(Map<String, dynamic> json) => MovieState(
  moviesList:
      json['moviesList'] == null
          ? null
          : MoviesList.fromJson(json['moviesList'] as Map<String, dynamic>),
  moviedetail:
      json['moviedetail'] == null
          ? null
          : MovieData.fromJson(json['moviedetail'] as Map<String, dynamic>),
  movieserie:
      json['movieserie'] == null
          ? null
          : MovieData.fromJson(json['movieserie'] as Map<String, dynamic>),
  movieEpisode:
      json['movieEpisode'] == null
          ? null
          : MovieEpisode.fromJson(json['movieEpisode'] as Map<String, dynamic>),
  movieSearch:
      json['movieSearch'] == null
          ? null
          : MovieSearch.fromJson(json['movieSearch'] as Map<String, dynamic>),
  title:
      (json['title'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const ["Theme", "Language"],
  history:
      (json['history'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$MovieStateToJson(MovieState instance) =>
    <String, dynamic>{
      'moviesList': instance.moviesList,
      'moviedetail': instance.moviedetail,
      'movieserie': instance.movieserie,
      'movieEpisode': instance.movieEpisode,
      'movieSearch': instance.movieSearch,
      'title': instance.title,
      'history': instance.history,
    };
