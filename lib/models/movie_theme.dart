import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'movie_theme.g.dart';

Moviedetail moviedetailFromJson(String str) =>
    Moviedetail.fromJson(json.decode(str));

String moviedetailToJson(Moviedetail data) => json.encode(data.toJson());

@JsonSerializable()
class Moviedetail {
  bool status;
  String msg;
  Data data;

  Moviedetail({required this.status, required this.msg, required this.data});

  factory Moviedetail.fromJson(Map<String, dynamic> json) => Moviedetail(
    status: json["status"],
    msg: json["msg"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "msg": msg,
    "data": data.toJson(),
  };
}

@JsonSerializable()
class Data {
  SeoOnPage seoOnPage;
  List<BreadCrumb> breadCrumb;
  String titlePage;
  List<Item> items;
  Params params;
  String typeList;
  String appDomainFrontend;
  String appDomainCdnImage;

  Data({
    required this.seoOnPage,
    required this.breadCrumb,
    required this.titlePage,
    required this.items,
    required this.params,
    required this.typeList,
    required this.appDomainFrontend,
    required this.appDomainCdnImage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    seoOnPage: SeoOnPage.fromJson(json["seoOnPage"]),
    breadCrumb: List<BreadCrumb>.from(
      json["breadCrumb"].map((x) => BreadCrumb.fromJson(x)),
    ),
    titlePage: json["titlePage"],
    items: List<Item>.from(json["items"].map((x) => Item.fromJson(x))),
    params: Params.fromJson(json["params"]),
    typeList: json["type_list"],
    appDomainFrontend: json["APP_DOMAIN_FRONTEND"],
    appDomainCdnImage: json["APP_DOMAIN_CDN_IMAGE"],
  );

  Map<String, dynamic> toJson() => {
    "seoOnPage": seoOnPage.toJson(),
    "breadCrumb": List<dynamic>.from(breadCrumb.map((x) => x.toJson())),
    "titlePage": titlePage,
    "items": List<dynamic>.from(items.map((x) => x.toJson())),
    "params": params.toJson(),
    "type_list": typeList,
    "APP_DOMAIN_FRONTEND": appDomainFrontend,
    "APP_DOMAIN_CDN_IMAGE": appDomainCdnImage,
  };
}

@JsonSerializable()
class BreadCrumb {
  String name;
  String? slug;
  bool isCurrent;
  int position;

  BreadCrumb({
    required this.name,
    this.slug,
    required this.isCurrent,
    required this.position,
  });

  factory BreadCrumb.fromJson(Map<String, dynamic> json) => BreadCrumb(
    name: json["name"],
    slug: json["slug"],
    isCurrent: json["isCurrent"],
    position: json["position"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "slug": slug,
    "isCurrent": isCurrent,
    "position": position,
  };
}

@JsonSerializable()
class Item {
  Tmdb tmdb;
  Imdb imdb;
  Created created;
  Created modified;
  @JsonKey(name: '_id')
  String id;
  String name;
  String slug;
  @JsonKey(name: 'origin_name')
  String originName;
  ItemType type;
  @JsonKey(name: 'poster_url')
  String posterUrl;
  @JsonKey(name: 'thumb_url')
  String thumbUrl;
  @JsonKey(name: 'sub_docquyen')
  bool subDocquyen;
  bool chieurap;
  String time;
  @JsonKey(name: 'episode_current')
  EpisodeCurrent episodeCurrent;
  Quality quality;
  Lang lang;
  int year;
  List<Category> category;
  List<Category> country;

  Item({
    required this.tmdb,
    required this.imdb,
    required this.created,
    required this.modified,
    required this.id,
    required this.name,
    required this.slug,
    required this.originName,
    required this.type,
    required this.posterUrl,
    required this.thumbUrl,
    required this.subDocquyen,
    required this.chieurap,
    required this.time,
    required this.episodeCurrent,
    required this.quality,
    required this.lang,
    required this.year,
    required this.category,
    required this.country,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    tmdb: Tmdb.fromJson(json["tmdb"]),
    imdb: Imdb.fromJson(json["imdb"]),
    created: Created.fromJson(json["created"]),
    modified: Created.fromJson(json["modified"]),
    id: json["_id"],
    name: json["name"],
    slug: json["slug"],
    originName: json["origin_name"],
    type: itemTypeValues.map[json["type"]]!,
    posterUrl: json["poster_url"],
    thumbUrl: json["thumb_url"],
    subDocquyen: json["sub_docquyen"],
    chieurap: json["chieurap"],
    time: json["time"],
    episodeCurrent: episodeCurrentValues.map[json["episode_current"]]!,
    quality: qualityValues.map[json["quality"]]!,
    lang: langValues.map[json["lang"]]!,
    year: json["year"],
    category: List<Category>.from(
      json["category"].map((x) => Category.fromJson(x)),
    ),
    country: List<Category>.from(
      json["country"].map((x) => Category.fromJson(x)),
    ),
  );

  Map<String, dynamic> toJson() => {
    "tmdb": tmdb.toJson(),
    "imdb": imdb.toJson(),
    "created": created.toJson(),
    "modified": modified.toJson(),
    "_id": id,
    "name": name,
    "slug": slug,
    "origin_name": originName,
    "type": itemTypeValues.reverse[type],
    "poster_url": posterUrl,
    "thumb_url": thumbUrl,
    "sub_docquyen": subDocquyen,
    "chieurap": chieurap,
    "time": time,
    "episode_current": episodeCurrentValues.reverse[episodeCurrent],
    "quality": qualityValues.reverse[quality],
    "lang": langValues.reverse[lang],
    "year": year,
    "category": List<dynamic>.from(category.map((x) => x.toJson())),
    "country": List<dynamic>.from(country.map((x) => x.toJson())),
  };
}

@JsonSerializable()
class Category {
  String id;
  String name;
  String slug;

  Category({required this.id, required this.name, required this.slug});

  factory Category.fromJson(Map<String, dynamic> json) =>
      Category(id: json["id"], name: json["name"], slug: json["slug"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name, "slug": slug};
}

@JsonSerializable()
class Created {
  DateTime time;

  Created({required this.time});

  factory Created.fromJson(Map<String, dynamic> json) =>
      Created(time: DateTime.parse(json["time"]));

  Map<String, dynamic> toJson() => {"time": time.toIso8601String()};
}

enum EpisodeCurrent { FULL }

final episodeCurrentValues = EnumValues({"Full": EpisodeCurrent.FULL});

class Imdb {
  dynamic id;

  Imdb({required this.id});

  factory Imdb.fromJson(Map<String, dynamic> json) => Imdb(id: json["id"]);

  Map<String, dynamic> toJson() => {"id": id};
}

enum Lang { VIETSUB, VIETSUB_THUYT_MINH }

final langValues = EnumValues({
  "Vietsub": Lang.VIETSUB,
  "Vietsub + Thuyết Minh": Lang.VIETSUB_THUYT_MINH,
});

enum Quality { FHD }

final qualityValues = EnumValues({"FHD": Quality.FHD});

@JsonSerializable()
class Tmdb {
  TmdbType type;
  String id;
  dynamic season;
  double voteAverage;
  int voteCount;

  Tmdb({
    required this.type,
    required this.id,
    required this.season,
    required this.voteAverage,
    required this.voteCount,
  });

  factory Tmdb.fromJson(Map<String, dynamic> json) => Tmdb(
    type: tmdbTypeValues.map[json["type"]]!,
    id: json["id"],
    season: json["season"],
    voteAverage: json["vote_average"]?.toDouble(),
    voteCount: json["vote_count"],
  );

  Map<String, dynamic> toJson() => {
    "type": tmdbTypeValues.reverse[type],
    "id": id,
    "season": season,
    "vote_average": voteAverage,
    "vote_count": voteCount,
  };
}

enum TmdbType { MOVIE }

final tmdbTypeValues = EnumValues({"movie": TmdbType.MOVIE});

enum ItemType { SINGLE }

final itemTypeValues = EnumValues({"single": ItemType.SINGLE});

@JsonSerializable()
class Params {
  String typeSlug;
  List<String> filterCategory;
  List<String> filterCountry;
  List<String> filterYear;
  List<String> filterType;
  String sortField;
  String sortType;
  Pagination pagination;

  Params({
    required this.typeSlug,
    required this.filterCategory,
    required this.filterCountry,
    required this.filterYear,
    required this.filterType,
    required this.sortField,
    required this.sortType,
    required this.pagination,
  });

  factory Params.fromJson(Map<String, dynamic> json) => Params(
    typeSlug: json["type_slug"],
    filterCategory: List<String>.from(json["filterCategory"].map((x) => x)),
    filterCountry: List<String>.from(json["filterCountry"].map((x) => x)),
    filterYear: List<String>.from(json["filterYear"].map((x) => x)),
    filterType: List<String>.from(json["filterType"].map((x) => x)),
    sortField: json["sortField"],
    sortType: json["sortType"],
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "type_slug": typeSlug,
    "filterCategory": List<dynamic>.from(filterCategory.map((x) => x)),
    "filterCountry": List<dynamic>.from(filterCountry.map((x) => x)),
    "filterYear": List<dynamic>.from(filterYear.map((x) => x)),
    "filterType": List<dynamic>.from(filterType.map((x) => x)),
    "sortField": sortField,
    "sortType": sortType,
    "pagination": pagination.toJson(),
  };
}

@JsonSerializable()
class Pagination {
  int totalItems;
  int totalItemsPerPage;
  int currentPage;
  int totalPages;

  Pagination({
    required this.totalItems,
    required this.totalItemsPerPage,
    required this.currentPage,
    required this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    totalItems: json["totalItems"],
    totalItemsPerPage: json["totalItemsPerPage"],
    currentPage: json["currentPage"],
    totalPages: json["totalPages"],
  );

  Map<String, dynamic> toJson() => {
    "totalItems": totalItems,
    "totalItemsPerPage": totalItemsPerPage,
    "currentPage": currentPage,
    "totalPages": totalPages,
  };
}

@JsonSerializable()
class SeoOnPage {
  String ogType;
  String titleHead;
  String descriptionHead;
  List<String> ogImage;
  String ogUrl;

  SeoOnPage({
    required this.ogType,
    required this.titleHead,
    required this.descriptionHead,
    required this.ogImage,
    required this.ogUrl,
  });

  factory SeoOnPage.fromJson(Map<String, dynamic> json) => SeoOnPage(
    ogType: json["og_type"],
    titleHead: json["titleHead"],
    descriptionHead: json["descriptionHead"],
    ogImage: List<String>.from(json["og_image"].map((x) => x)),
    ogUrl: json["og_url"],
  );

  Map<String, dynamic> toJson() => {
    "og_type": ogType,
    "titleHead": titleHead,
    "descriptionHead": descriptionHead,
    "og_image": List<dynamic>.from(ogImage.map((x) => x)),
    "og_url": ogUrl,
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
