import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/features/ongoing_seasons/controller/ongoing_contr.dart';
import 'package:anime_tracker/features/ongoing_seasons/view/detail_screen.dart';
import 'package:anime_tracker/features/widgets/anime_view_widget.dart';
import 'package:anime_tracker/util/knavigate.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpcomingAnimeView extends ConsumerStatefulWidget {
  const UpcomingAnimeView({super.key});

  @override
  ConsumerState<UpcomingAnimeView> createState() => _UpcomingAnimeViewState();
}

class _UpcomingAnimeViewState extends ConsumerState<UpcomingAnimeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // When within 200px of the bottom, fetch the next page
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(upcomingAnimeProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(upcomingAnimeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Anime Tracker',
          style: kTextStyle(fontSize: 20, isBold: true, fontColor: AppColors.primary),
        ),
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(AnimePaginationState state) {
    if (state.animeList.isEmpty && state.error != null) {
      return Center(
        child: Text(state.error!,
            style: const TextStyle(color: AppColors.textSecondary)),
      );
    }
    if (state.animeList.isEmpty && state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(upcomingAnimeProvider);
      },
      child: ListView.builder(
        controller: _scrollController,
        itemCount: 1 + state.animeList.length + (state.hasNextPage ? 1 : 0),
        itemBuilder: (context, index) {
          // Section header
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'COMING SOON',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Upcoming',
                    style: kTextStyle(fontSize: 28, isBold: true),
                  ),
                ],
              ),
            );
          }

          final itemIndex = index - 1;

          if (itemIndex == state.animeList.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final anime = state.animeList[itemIndex];
          return GestureDetector(
            onTap: () {
              context.push(AnimeDetailScreen(anime: anime));
            },
            child: AnimeViewWidget(anime: anime, isOngoing: false),
          );
        },
      ),
    );
  }
}
