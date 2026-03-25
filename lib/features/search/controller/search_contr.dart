import 'package:anime_tracker/features/search/service/search_service.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

var searchController = FutureProvider.family<List<Anime>, String>((ref, query) {
  return ref.watch(queryProvider).queryService(query);
});
