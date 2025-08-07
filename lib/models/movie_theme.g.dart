// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_theme.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Moviedetail _$MoviedetailFromJson(Map<String, dynamic> json) => Moviedetail(
  status: json['status'] as bool,
  msg: json['msg'] as String,
  data: Data.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MoviedetailToJson(Moviedetail instance) =>
    <String, dynamic>{
      'status': instance.status,
      'msg': instance.msg,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  seoOnPage: SeoOnPage.fromJson(json['seoOnPage'] as Map<String, dynamic>),
  breadCrumb:
      (json['breadCrumb'] as List<dynamic>)
          .map((e) => BreadCrumb.fromJson(e as Map<String, dynamic>))
          .toList(),
  titlePage: json['titlePage'] as String,
  items:
      (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
  params: Params.fromJson(json['params'] as Map<String, dynamic>),
  typeList: json['typeList'] as String,
  appDomainFrontend: json['appDomainFrontend'] as String,
  appDomainCdnImage: json['appDomainCdnImage'] as String,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'seoOnPage': instance.seoOnPage,
  'breadCrumb': instance.breadCrumb,
  'titlePage': instance.titlePage,
  'items': instance.items,
  'params': instance.params,
  'typeList': instance.typeList,
  'appDomainFrontend': instance.appDomainFrontend,
  'appDomainCdnImage': instance.appDomainCdnImage,
};

BreadCrumb _$BreadCrumbFromJson(Map<String, dynamic> json) => BreadCrumb(
  name: json['name'] as String,
  slug: json['slug'] as String?,
  isCurrent: json['isCurrent'] as bool,
  position: (json['position'] as num).toInt(),
);

Map<String, dynamic> _$BreadCrumbToJson(BreadCrumb instance) =>
    <String, dynamic>{
      'name': instance.name,
      'slug': instance.slug,
      'isCurrent': instance.isCurrent,
      'position': instance.position,
    };

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  tmdb: Tmdb.fromJson(json['tmdb'] as Map<String, dynamic>),
  imdb: Imdb.fromJson(json['imdb'] as Map<String, dynamic>),
  created: Created.fromJson(json['created'] as Map<String, dynamic>),
  modified: Created.fromJson(json['modified'] as Map<String, dynamic>),
  id: json['_id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  originName: json['origin_name'] as String,
  type: $enumDecode(_$ItemTypeEnumMap, json['type']),
  posterUrl: json['poster_url'] as String,
  thumbUrl: json['thumb_url'] as String,
  subDocquyen: json['sub_docquyen'] as bool,
  chieurap: json['chieurap'] as bool,
  time: json['time'] as String,
  episodeCurrent: $enumDecode(_$EpisodeCurrentEnumMap, json['episode_current']),
  quality: $enumDecode(_$QualityEnumMap, json['quality']),
  lang: $enumDecode(_$LangEnumMap, json['lang']),
  year: (json['year'] as num).toInt(),
  category:
      (json['category'] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
  country:
      (json['country'] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'tmdb': instance.tmdb,
  'imdb': instance.imdb,
  'created': instance.created,
  'modified': instance.modified,
  '_id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'origin_name': instance.originName,
  'type': _$ItemTypeEnumMap[instance.type]!,
  'poster_url': instance.posterUrl,
  'thumb_url': instance.thumbUrl,
  'sub_docquyen': instance.subDocquyen,
  'chieurap': instance.chieurap,
  'time': instance.time,
  'episode_current': _$EpisodeCurrentEnumMap[instance.episodeCurrent]!,
  'quality': _$QualityEnumMap[instance.quality]!,
  'lang': _$LangEnumMap[instance.lang]!,
  'year': instance.year,
  'category': instance.category,
  'country': instance.country,
};

const _$ItemTypeEnumMap = {ItemType.SINGLE: 'SINGLE'};

const _$EpisodeCurrentEnumMap = {EpisodeCurrent.FULL: 'FULL'};

const _$QualityEnumMap = {Quality.FHD: 'FHD'};

const _$LangEnumMap = {
  Lang.VIETSUB: 'VIETSUB',
  Lang.VIETSUB_THUYT_MINH: 'VIETSUB_THUYT_MINH',
};

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
};

Created _$CreatedFromJson(Map<String, dynamic> json) =>
    Created(time: DateTime.parse(json['time'] as String));

Map<String, dynamic> _$CreatedToJson(Created instance) => <String, dynamic>{
  'time': instance.time.toIso8601String(),
};

Tmdb _$TmdbFromJson(Map<String, dynamic> json) => Tmdb(
  type: $enumDecode(_$TmdbTypeEnumMap, json['type']),
  id: json['id'] as String,
  season: json['season'],
  voteAverage: (json['voteAverage'] as num).toDouble(),
  voteCount: (json['voteCount'] as num).toInt(),
);

Map<String, dynamic> _$TmdbToJson(Tmdb instance) => <String, dynamic>{
  'type': _$TmdbTypeEnumMap[instance.type]!,
  'id': instance.id,
  'season': instance.season,
  'voteAverage': instance.voteAverage,
  'voteCount': instance.voteCount,
};

const _$TmdbTypeEnumMap = {TmdbType.MOVIE: 'MOVIE'};

Params _$ParamsFromJson(Map<String, dynamic> json) => Params(
  typeSlug: json['typeSlug'] as String,
  filterCategory:
      (json['filterCategory'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
  filterCountry:
      (json['filterCountry'] as List<dynamic>).map((e) => e as String).toList(),
  filterYear:
      (json['filterYear'] as List<dynamic>).map((e) => e as String).toList(),
  filterType:
      (json['filterType'] as List<dynamic>).map((e) => e as String).toList(),
  sortField: json['sortField'] as String,
  sortType: json['sortType'] as String,
  pagination: Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ParamsToJson(Params instance) => <String, dynamic>{
  'typeSlug': instance.typeSlug,
  'filterCategory': instance.filterCategory,
  'filterCountry': instance.filterCountry,
  'filterYear': instance.filterYear,
  'filterType': instance.filterType,
  'sortField': instance.sortField,
  'sortType': instance.sortType,
  'pagination': instance.pagination,
};

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
  totalItems: (json['totalItems'] as num).toInt(),
  totalItemsPerPage: (json['totalItemsPerPage'] as num).toInt(),
  currentPage: (json['currentPage'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
);

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'totalItemsPerPage': instance.totalItemsPerPage,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
    };

SeoOnPage _$SeoOnPageFromJson(Map<String, dynamic> json) => SeoOnPage(
  ogType: json['ogType'] as String,
  titleHead: json['titleHead'] as String,
  descriptionHead: json['descriptionHead'] as String,
  ogImage: (json['ogImage'] as List<dynamic>).map((e) => e as String).toList(),
  ogUrl: json['ogUrl'] as String,
);

Map<String, dynamic> _$SeoOnPageToJson(SeoOnPage instance) => <String, dynamic>{
  'ogType': instance.ogType,
  'titleHead': instance.titleHead,
  'descriptionHead': instance.descriptionHead,
  'ogImage': instance.ogImage,
  'ogUrl': instance.ogUrl,
};
