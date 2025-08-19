// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_episode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieEpisode _$MovieEpisodeFromJson(Map<String, dynamic> json) => MovieEpisode(
  status: json['status'] as bool?,
  msg: json['msg'] as String?,
  movie:
      json['movie'] == null
          ? null
          : Movie.fromJson(json['movie'] as Map<String, dynamic>),
  episodes:
      (json['episodes'] as List<dynamic>?)
          ?.map((e) => Episode.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$MovieEpisodeToJson(MovieEpisode instance) =>
    <String, dynamic>{
      'status': instance.status,
      'msg': instance.msg,
      'movie': instance.movie,
      'episodes': instance.episodes,
    };

Episode _$EpisodeFromJson(Map<String, dynamic> json) => Episode(
  serverName: json['server_name'] as String?,
  serverData:
      (json['server_data'] as List<dynamic>?)
          ?.map((e) => ServerDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$EpisodeToJson(Episode instance) => <String, dynamic>{
  'server_name': instance.serverName,
  'server_data': instance.serverData,
};

ServerDatum _$ServerDatumFromJson(Map<String, dynamic> json) => ServerDatum(
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  filename: json['filename'] as String?,
  linkEmbed: json['link_embed'] as String?,
  linkM3U8: json['link_m3u8'] as String?,
);

Map<String, dynamic> _$ServerDatumToJson(ServerDatum instance) =>
    <String, dynamic>{
      'name': instance.name,
      'slug': instance.slug,
      'filename': instance.filename,
      'link_embed': instance.linkEmbed,
      'link_m3u8': instance.linkM3U8,
    };

Movie _$MovieFromJson(Map<String, dynamic> json) => Movie(
  created:
      json['created'] == null
          ? null
          : Created.fromJson(json['created'] as Map<String, dynamic>),
  modified:
      json['modified'] == null
          ? null
          : Created.fromJson(json['modified'] as Map<String, dynamic>),
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  originName: json['originName'] as String?,
  content: json['content'] as String?,
  type: json['type'] as String?,
  status: json['status'] as String?,
  posterUrl: json['posterUrl'] as String?,
  thumbUrl: json['thumbUrl'] as String?,
  isCopyright: json['isCopyright'] as bool?,
  subDocquyen: json['subDocquyen'] as bool?,
  chieurap: json['chieurap'] as bool?,
  trailerUrl: json['trailerUrl'] as String?,
  time: json['time'] as String?,
  episodeCurrent: json['episodeCurrent'] as String?,
  episodeTotal: json['episodeTotal'] as String?,
  quality: json['quality'] as String?,
  lang: json['lang'] as String?,
  notify: json['notify'] as String?,
  showtimes: json['showtimes'] as String?,
  year: (json['year'] as num?)?.toInt(),
  view: (json['view'] as num?)?.toInt(),
  actor: (json['actor'] as List<dynamic>?)?.map((e) => e as String).toList(),
  director:
      (json['director'] as List<dynamic>?)?.map((e) => e as String).toList(),
  category: json['category'] as List<dynamic>?,
  country:
      (json['country'] as List<dynamic>?)
          ?.map((e) => Country.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$MovieToJson(Movie instance) => <String, dynamic>{
  'created': instance.created,
  'modified': instance.modified,
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'originName': instance.originName,
  'content': instance.content,
  'type': instance.type,
  'status': instance.status,
  'posterUrl': instance.posterUrl,
  'thumbUrl': instance.thumbUrl,
  'isCopyright': instance.isCopyright,
  'subDocquyen': instance.subDocquyen,
  'chieurap': instance.chieurap,
  'trailerUrl': instance.trailerUrl,
  'time': instance.time,
  'episodeCurrent': instance.episodeCurrent,
  'episodeTotal': instance.episodeTotal,
  'quality': instance.quality,
  'lang': instance.lang,
  'notify': instance.notify,
  'showtimes': instance.showtimes,
  'year': instance.year,
  'view': instance.view,
  'actor': instance.actor,
  'director': instance.director,
  'category': instance.category,
  'country': instance.country,
};

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
);

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
};

Created _$CreatedFromJson(Map<String, dynamic> json) => Created(
  time: json['time'] == null ? null : DateTime.parse(json['time'] as String),
);

Map<String, dynamic> _$CreatedToJson(Created instance) => <String, dynamic>{
  'time': instance.time?.toIso8601String(),
};
