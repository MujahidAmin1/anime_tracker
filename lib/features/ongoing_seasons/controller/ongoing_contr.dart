import 'package:anime_tracker/features/ongoing_seasons/service/ongoing_service_api.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State class that holds the paginated anime list and pagination metadata.
class OngoingAnimeState {
  final List<Anime> animeList;
  final int currentPage;
  final bool hasNextPage;
  final bool isLoading;
  final String? error;

  const OngoingAnimeState({
    this.animeList = const [],
    this.currentPage = 0,
    this.hasNextPage = true,
    this.isLoading = false,
    this.error,
  });

  OngoingAnimeState copyWith({
    List<Anime>? animeList,
    int? currentPage,
    bool? hasNextPage,
    bool? isLoading,
    String? error,
  }) {
    return OngoingAnimeState(
      animeList: animeList ?? this.animeList,
      currentPage: currentPage ?? this.currentPage,
      hasNextPage: hasNextPage ?? this.hasNextPage,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Notifier that manages fetching paginated ongoing anime.
class OngoingAnimeNotifier extends Notifier<OngoingAnimeState> {
  @override
  OngoingAnimeState build() {
    // Fetch the first page after initialization
    Future.microtask(() => fetchNextPage());
    return const OngoingAnimeState();
  }

  Future<void> fetchNextPage() async {
    // Don't fetch if already loading or no more pages
    if (state.isLoading || !state.hasNextPage) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final api = ref.read(ongoingListProvider);
      final nextPage = state.currentPage + 1;
      final response = await api.fetchOngoingAnime(page: nextPage);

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

/// Provider for the paginated ongoing anime state.
final ongoingAnimeProvider =
    NotifierProvider.autoDispose<OngoingAnimeNotifier, OngoingAnimeState>(
  OngoingAnimeNotifier.new,
);
