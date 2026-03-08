import 'package:anime_tracker/features/ongoing_seasons/controller/ongoing_contr.dart';
import 'package:anime_tracker/features/ongoing_seasons/view/detail_screen.dart';
import 'package:anime_tracker/features/widgets/anime_view_widget.dart';
import 'package:anime_tracker/util/knavigate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OngoingAnimeView extends ConsumerStatefulWidget {
  const OngoingAnimeView({super.key});

  @override
  ConsumerState<OngoingAnimeView> createState() => _OngoingAnimeViewState();
}

class _OngoingAnimeViewState extends ConsumerState<OngoingAnimeView> {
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
      ref.read(ongoingAnimeProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ongoingAnimeProvider);

    return Scaffold(
      body: _buildBody(state),
    );
  }

  Widget _buildBody(AnimePaginationState state) {
    if (state.animeList.isEmpty && state.error != null) {
      return Center(child: Text(state.error!));
    }
    if (state.animeList.isEmpty && state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      controller: _scrollController,
      // +1 for the bottom loading indicator when there are more pages
      itemCount: state.animeList.length + (state.hasNextPage ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.animeList.length) {
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final anime = state.animeList[index];
        return GestureDetector(
          onTap: (){
            context.push(AnimeDetailScreen(anime: anime));
          },
          child: AnimeViewWidget(
            imgUrl: anime.images!.jpg.imageUrl!, 
            title: anime.title, 
            members: anime.members?.toString() ?? 'N/A', 
            rank: anime.rank?.toString() ?? 'N/A',
            ),
        );
      },
    );
  }
}
