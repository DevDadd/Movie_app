// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_episode.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieEpisode _$MovieEpisodeFromJson(Map<String, dynamic> json) => MovieEpisode(
  status: json['status'] as bool,
  msg: json['msg'] as String,
  movie: Movie.fromJson(json['movie'] as Map<String, dynamic>),
  episodes:
      (json['episodes'] as List<dynamic>)
          .map((e) => Episode.fromJson(e as Map<String, dynamic>))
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
  serverName: json['server_name'] as String,
  serverData:
      (json['server_data'] as List<dynamic>)
          .map((e) => ServerDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$EpisodeToJson(Episode instance) => <String, dynamic>{
  'server_name': instance.serverName,
  'server_data': instance.serverData,
};

ServerDatum _$ServerDatumFromJson(Map<String, dynamic> json) => ServerDatum(
  name: json['name'] as String,
  slug: json['slug'] as String,
  filename: json['filename'] as String,
  linkEmbed: json['link_embed'] as String,
  linkM3U8: json['link_m3u8'] as String,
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
  id: json['_id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
  originName: json['origin_name'] as String,
  content: json['content'] as String,
  type: json['type'] as String,
  status: json['status'] as String,
  posterUrl: json['poster_url'] as String,
  thumbUrl: json['thumb_url'] as String,
  isCopyright: json['is_copyright'] as bool,
  subDocquyen: json['sub_docquyen'] as bool,
  chieurap: json['chieurap'] as bool,
  trailerUrl: json['trailer_url'] as String,
  time: json['time'] as String,
  episodeCurrent: json['episode_current'] as String,
  episodeTotal: json['episode_totle'] as String,
  quality: json['quality'] as String,
  lang: json['lang'] as String,
  notify: json['notify'] as String,
  showtimes: json['showtimes'] as String,
  year: (json['year'] as num).toInt(),
  view: (json['view'] as num).toInt(),
  actor: (json['actor'] as List<dynamic>).map((e) => e as String).toList(),
  director:
      (json['director'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$MovieToJson(Movie instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'origin_name': instance.originName,
  'content': instance.content,
  'type': instance.type,
  'status': instance.status,
  'poster_url': instance.posterUrl,
  'thumb_url': instance.thumbUrl,
  'is_copyright': instance.isCopyright,
  'sub_docquyen': instance.subDocquyen,
  'chieurap': instance.chieurap,
  'trailer_url': instance.trailerUrl,
  'time': instance.time,
  'episode_current': instance.episodeCurrent,
  'episode_totle': instance.episodeTotal,
  'quality': instance.quality,
  'lang': instance.lang,
  'notify': instance.notify,
  'showtimes': instance.showtimes,
  'year': instance.year,
  'view': instance.view,
  'actor': instance.actor,
  'director': instance.director,
};
