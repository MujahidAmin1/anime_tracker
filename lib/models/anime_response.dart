import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/models/pagination.dart';

class AnimeResponse {
  final Pagination pagination;
  final List<Anime> data;

  AnimeResponse({
    required this.pagination,
    required this.data,
  });

  factory AnimeResponse.fromJson(Map<String, dynamic> json) => AnimeResponse(
        pagination: Pagination.fromJson(json['pagination'] ?? {}),
        data: json['data'] != null
            ? List<Anime>.from(json['data'].map((x) => Anime.fromJson(x)))
            : [],
      );
}
