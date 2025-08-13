import 'package:json_annotation/json_annotation.dart';
import 'package:movie_app/models/movie_theme.dart';

part 'movie_search.g.dart';

@JsonSerializable()
class MovieSearch {
  String? status;
  String? msg;
  Data? data;

  MovieSearch({this.status, this.msg, this.data});
  factory MovieSearch.fromJson(Map<String, dynamic> json) =>
      _$MovieSearchFromJson(json);

  Map<String, dynamic> toJson() => _$MovieSearchToJson(this);
}

@JsonSerializable()
class Data {
  String? titlePage;
  List<Item>? items;
  @JsonKey(name: 'type_list')
  String? typeList;
  @JsonKey(name: 'APP_DOMAIN_FRONTEND')
  String? appDomainFrontend;
  @JsonKey(name: 'APP_DOMAIN_CDN_IMAGE')
  String? appDomainCdnImage;

  Data({
    this.titlePage,
    this.items,
    this.typeList,
    this.appDomainFrontend,
    this.appDomainCdnImage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
