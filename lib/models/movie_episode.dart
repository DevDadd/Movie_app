import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'movie_episode.g.dart';

@JsonSerializable()
class MovieEpisode {
  bool? status;
  String? msg;
  Movie? movie;
  List<Episode>? episodes;

  MovieEpisode({this.status, this.msg, this.movie, this.episodes});
  factory MovieEpisode.fromJson(Map<String, dynamic> json) =>
      _$MovieEpisodeFromJson(json);

  Map<String, dynamic> toJson() => _$MovieEpisodeToJson(this);
}

@JsonSerializable()
class Episode {
  @JsonKey(name: 'server_name')
  String? serverName;
  @JsonKey(name: 'server_data')
  List<ServerDatum>? serverData;

  Episode({this.serverName, this.serverData});
  factory Episode.fromJson(Map<String, dynamic> json) =>
      _$EpisodeFromJson(json);

  Map<String, dynamic> toJson() => _$EpisodeToJson(this);
}

@JsonSerializable()
class ServerDatum {
  String? name;
  String? slug;
  String? filename;
  @JsonKey(name: 'link_embed')
  String? linkEmbed;
  @JsonKey(name: 'link_m3u8')
  String? linkM3U8;

  ServerDatum({
    this.name,
    this.slug,
    this.filename,
    this.linkEmbed,
    this.linkM3U8,
  });

  factory ServerDatum.fromJson(Map<String, dynamic> json) =>
      _$ServerDatumFromJson(json);

  Map<String, dynamic> toJson() => _$ServerDatumToJson(this);
}

@JsonSerializable()
class Movie {
  Created? created;
  Created? modified;
  String? id;
  String? name;
  String? slug;
  String? originName;
  String? content;
  String? type;
  String? status;
  String? posterUrl;
  String? thumbUrl;
  bool? isCopyright;
  bool? subDocquyen;
  bool? chieurap;
  String? trailerUrl;
  String? time;
  String? episodeCurrent;
  String? episodeTotal;
  String? quality;
  String? lang;
  String? notify;
  String? showtimes;
  int? year;
  int? view;
  List<String>? actor;
  List<String>? director;
  List<dynamic>? category;
  List<Country>? country;

  Movie({
    this.created,
    this.modified,
    this.id,
    this.name,
    this.slug,
    this.originName,
    this.content,
    this.type,
    this.status,
    this.posterUrl,
    this.thumbUrl,
    this.isCopyright,
    this.subDocquyen,
    this.chieurap,
    this.trailerUrl,
    this.time,
    this.episodeCurrent,
    this.episodeTotal,
    this.quality,
    this.lang,
    this.notify,
    this.showtimes,
    this.year,
    this.view,
    this.actor,
    this.director,
    this.category,
    this.country,
  });
  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);

  Map<String, dynamic> toJson() => _$MovieToJson(this);
}

@JsonSerializable()
class Country {
  String? id;
  String? name;
  String? slug;

  Country({this.id, this.name, this.slug});
  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  Map<String, dynamic> toJson() => _$CountryToJson(this);
}

@JsonSerializable()
class Created {
  DateTime? time;

  Created({this.time});

  factory Created.fromJson(Map<String, dynamic> json) =>
      _$CreatedFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedToJson(this);
}
