
import 'dart:developer';

import 'package:anime_tracker/models/anime_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

var upcomingListProvider = Provider<UpcomingServiceApi>((ref) => UpcomingServiceApi());

class UpcomingServiceApi {
  final Dio _dio = Dio();

  Future<AnimeResponse> fetchUpcomingAnime({int page = 1}) async {
    final String uri = "https://api.jikan.moe/v4/seasons/upcoming?page=$page";
    final response = await _dio.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = response.data;
      log("Fetched page $page — status: ${response.statusCode}");
      return AnimeResponse.fromJson(json);
    } else {
      throw Exception('Failed to load upcoming anime');
    }
  }
}