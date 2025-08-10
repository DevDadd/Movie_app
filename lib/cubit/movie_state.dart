import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_episode.dart';
import 'package:movie_app/models/movie_list.dart';
import 'package:movie_app/models/movie_search.dart';
import 'package:movie_app/models/movie_theme.dart';

part 'movie_state.g.dart';

@CopyWith()
class MovieState extends Equatable {
  const MovieState({
    this.moviesList,
    this.moviedetail,
    this.movieserie,
    this.movieEpisode,
    this.movieSearch,
    this.iconsList = const [Icons.switch_access_shortcut, Icons.language],
    this.title = const ["Theme", "Language"],
  });

  final MoviesList? moviesList;
  final MovieData? moviedetail;
  final MovieData? movieserie;
  final MovieEpisode? movieEpisode;
  final MovieSearch? movieSearch;
  final List<IconData> iconsList;
  final List<String> title;
  @override
  List<Object?> get props => [
    moviesList,
    moviedetail,
    movieserie,
    movieEpisode,
    movieSearch,
    iconsList,
    title,
  ];
}
