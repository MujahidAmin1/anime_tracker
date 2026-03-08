import 'package:anime_tracker/features/ongoing_seasons/service/ongoing_service_api.dart';
import 'package:anime_tracker/features/upcoming/service/upcoming_service.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/models/anime_response.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Generic state class that holds a paginated anime list.
class AnimePaginationState {
  final List<Anime> animeList;
  final int currentPage;
  final bool hasNextPage;
  final bool isLoading;
  final String? error;

  const AnimePaginationState({
    this.animeList = const [],
    this.currentPage = 0,
    this.hasNextPage = true,
    this.isLoading = false,
    this.error,
  });

  AnimePaginationState copyWith({
    List<Anime>? animeList,
    int? currentPage,
    bool? hasNextPage,
    bool? isLoading,
    String? error,
  }) {
    return AnimePaginationState(
      animeList: animeList ?? this.animeList,
      currentPage: currentPage ?? this.currentPage,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}


abstract class AnimePaginationNotifier extends Notifier<AnimePaginationState> {
  @override
  AnimePaginationState build() {
    Future.microtask(() => fetchNextPage());
    return const AnimePaginationState();
  }


  Future<AnimeResponse> fetchApi(int page);

  Future<void> fetchNextPage() async {
    if (state.isLoading || !state.hasNextPage) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final nextPage = state.currentPage + 1;
      final response = await fetchApi(nextPage);

      state = state.copyWith(
        animeList: [...state.animeList, ...response.data],
        currentPage: response.pagination.currentPage,
        hasNextPage: response.pagination.hasNextPage,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}


class OngoingAnimeNotifier extends AnimePaginationNotifier {
  @override
  Future<AnimeResponse> fetchApi(int page) {
    final api = ref.read(ongoingListProvider);
    return api.fetchOngoingAnime(page: page);
  }
}

final ongoingAnimeProvider =
    NotifierProvider.autoDispose<OngoingAnimeNotifier, AnimePaginationState>(
  OngoingAnimeNotifier.new,
);


class UpcomingAnimeNotifier extends AnimePaginationNotifier {
  @override
  Future<AnimeResponse> fetchApi(int page) {
    final api = ref.read(upcomingListProvider);
    return api.fetchUpcomingAnime(page: page);
  }
}

final upcomingAnimeProvider =
    NotifierProvider.autoDispose<UpcomingAnimeNotifier, AnimePaginationState>(
  UpcomingAnimeNotifier.new,
);
