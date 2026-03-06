import 'package:anime_tracker/features/ongoing_seasons/controller/ongoing_contr.dart';
import 'package:anime_tracker/features/widgets/anime_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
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
      appBar: AppBar(title: const Text('Anime Tracker')),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(OngoingAnimeState state) {
    // Show error if the list is empty and there's an error (first load failed)
    if (state.animeList.isEmpty && state.error != null) {
      return Center(child: Text(state.error!));
    }

    // Show loading spinner on initial load
    if (state.animeList.isEmpty && state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      controller: _scrollController,
      // +1 for the bottom loading indicator when there are more pages
      itemCount: state.animeList.length + (state.hasNextPage ? 1 : 0),
      itemBuilder: (context, index) {
        // Bottom loading indicator
        if (index == state.animeList.length) {
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final anime = state.animeList[index];
        return AnimeViewWidget(
          imgUrl: anime.images!.jpg.imageUrl!, 
          title: anime.title, 
          members: anime.members?.toString() ?? 'N/A', 
          rank: anime.rank?.toString() ?? 'N/A',
          );
      },
    );
  }
}
