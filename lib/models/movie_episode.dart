import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'movie_episode.g.dart';

@JsonSerializable()
class MovieEpisode {
  bool status;
  String msg;
  Movie movie;
  List<Episode> episodes;

  MovieEpisode({
    required this.status,
    required this.msg,
    required this.movie,
    required this.episodes,
  });

  factory MovieEpisode.fromJson(Map<String, dynamic> json) =>
      _$MovieEpisodeFromJson(json);

  Map<String, dynamic> toJson() => _$MovieEpisodeToJson(this);
}

@JsonSerializable()
class Episode {
  @JsonKey(name: 'server_name')
  String serverName;

  @JsonKey(name: 'server_data')
  List<ServerDatum> serverData;

  Episode({required this.serverName, required this.serverData});

  factory Episode.fromJson(Map<String, dynamic> json) =>
      _$EpisodeFromJson(json);

  Map<String, dynamic> toJson() => _$EpisodeToJson(this);
}

@JsonSerializable()
class ServerDatum {
  String name;
  String slug;
  String filename;

  @JsonKey(name: 'link_embed')
  String linkEmbed;

  @JsonKey(name: 'link_m3u8')
  String linkM3U8;

  ServerDatum({
    required this.name,
    required this.slug,
    required this.filename,
    required this.linkEmbed,
    required this.linkM3U8,
  });

  factory ServerDatum.fromJson(Map<String, dynamic> json) =>
      _$ServerDatumFromJson(json);

  Map<String, dynamic> toJson() => _$ServerDatumToJson(this);
}

@JsonSerializable()
class Movie {
  @JsonKey(name: '_id')
  String id;
  String name;
  String slug;

  @JsonKey(name: 'origin_name')
  String originName;

  String content;
  String type;
  String status;

  @JsonKey(name: 'poster_url')
  String posterUrl;

  @JsonKey(name: 'thumb_url')
  String thumbUrl;

  @JsonKey(name: 'is_copyright')
  bool isCopyright;

  @JsonKey(name: 'sub_docquyen')
  bool subDocquyen;

  bool chieurap;

  @JsonKey(name: 'trailer_url')
  String trailerUrl;

  String time;

  @JsonKey(name: 'episode_current')
  String episodeCurrent;

  @JsonKey(name: 'episode_totle')
  String episodeTotal;

  String quality;
  String lang;
  String notify;
  String showtimes;
  int year;
  int view;
  List<String> actor;
  List<String> director;

  Movie({
    required this.id,
    required this.name,
    required this.slug,
    required this.originName,
    required this.content,
    required this.type,
    required this.status,
    required this.posterUrl,
    required this.thumbUrl,
    required this.isCopyright,
    required this.subDocquyen,
    required this.chieurap,
    required this.trailerUrl,
    required this.time,
    required this.episodeCurrent,
    required this.episodeTotal,
    required this.quality,
    required this.lang,
    required this.notify,
    required this.showtimes,
    required this.year,
    required this.view,
    required this.actor,
    required this.director,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);

  Map<String, dynamic> toJson() => _$MovieToJson(this);
}
