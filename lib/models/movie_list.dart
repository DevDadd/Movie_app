import 'package:json_annotation/json_annotation.dart';
import 'package:movie_app/models/movie_search.dart';
import 'package:movie_app/models/movie_theme.dart';
part 'movie_list.g.dart';

@JsonSerializable()
class MoviesList {
  bool status;
  String? msg;
  List<Item> items;

  MoviesList({required this.status, required this.msg, required this.items});

  factory MoviesList.fromJson(Map<String, dynamic> json) =>
      _$MoviesListFromJson(json);

  Map<String, dynamic> toJson() => _$MoviesListToJson(this);
}
