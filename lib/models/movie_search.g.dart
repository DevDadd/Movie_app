// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_search.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieSearch _$MovieSearchFromJson(Map<String, dynamic> json) => MovieSearch(
  status: json['status'] as String?,
  msg: json['msg'] as String?,
  data:
      json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MovieSearchToJson(MovieSearch instance) =>
    <String, dynamic>{
      'status': instance.status,
      'msg': instance.msg,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  titlePage: json['titlePage'] as String?,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
  typeList: json['type_list'] as String?,
  appDomainFrontend: json['APP_DOMAIN_FRONTEND'] as String?,
  appDomainCdnImage: json['APP_DOMAIN_CDN_IMAGE'] as String?,
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'titlePage': instance.titlePage,
  'items': instance.items,
  'type_list': instance.typeList,
  'APP_DOMAIN_FRONTEND': instance.appDomainFrontend,
  'APP_DOMAIN_CDN_IMAGE': instance.appDomainCdnImage,
};

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  id: json['_id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  originName: json['origin_name'] as String?,
  posterUrl: json['poster_url'] as String?,
  thumbUrl: json['thumb_url'] as String?,
  subDocquyen: json['sub_docquyen'] as bool?,
  chieurap: json['chieurap'] as bool?,
  time: json['time'] as String?,
  episodeCurrent: json['episode_current'] as String?,
  year: (json['year'] as num?)?.toInt(),
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'origin_name': instance.originName,
  'poster_url': instance.posterUrl,
  'thumb_url': instance.thumbUrl,
  'sub_docquyen': instance.subDocquyen,
  'chieurap': instance.chieurap,
  'time': instance.time,
  'episode_current': instance.episodeCurrent,
  'year': instance.year,
};
