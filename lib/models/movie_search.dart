import 'package:json_annotation/json_annotation.dart';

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

@JsonSerializable()
class Item {
  @JsonKey(name: '_id')
  String? id;
  String? name;
  String? slug;
  @JsonKey(name: 'origin_name')
  String? originName;
  @JsonKey(name: 'poster_url')
  String? posterUrl;
  @JsonKey(name: 'thumb_url')
  String? thumbUrl;
  @JsonKey(name: 'sub_docquyen')
  bool? subDocquyen;
  bool? chieurap;
  String? time;
  @JsonKey(name: 'episode_current')
  String? episodeCurrent;
  int? year;

  Item({
    this.id,
    this.name,
    this.slug,
    this.originName,
    this.posterUrl,
    this.thumbUrl,
    this.subDocquyen,
    this.chieurap,
    this.time,
    this.episodeCurrent,
    this.year,
  });
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  Map<String, dynamic> toJson() => _$ItemToJson(this);
}
