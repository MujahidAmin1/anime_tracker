
import 'package:anime_tracker/models/anime.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


var queryProvider = Provider<SearchService>((ref) => SearchService());


class SearchService {
  final Dio _dio = Dio();

  Future<List<Anime>> queryService(String query) async {
    final String uri = "https://api.jikan.moe/v4/anime";
    final response = await _dio.get(uri, queryParameters: {'q': query});

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = response.data;
      final List<dynamic> results = json['data'];
      return results.map((e) => Anime.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load anime");
    }
  }
}