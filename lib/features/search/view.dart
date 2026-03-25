import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/features/search/controller/search_contr.dart';
import 'package:anime_tracker/features/search/widget/search_card_widget.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late TextEditingController _searchController;
  String _query = '';
  @override
  void initState() {
    _searchController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var searchQueryProvider = ref.watch(
      searchController(_searchController.text),
    );
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Search Anime',
          style: kTextStyle(fontSize: 20, isBold: true, fontColor: AppColors.primary),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          spacing: 4,
          children: [
            TextField(
              style: kTextStyle(),
              cursorColor: AppColors.primary,
              controller: _searchController,
              onSubmitted: (value) {
                setState(() => _query = value.trim());
              },
              decoration: InputDecoration(
                hintText: 'Search anime...',
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.textOnSurfaceVariant),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: _query.isEmpty
                  ? Center(
                      child: Text('Search for an anime',
                          style: const TextStyle(
                              color: AppColors.textSecondary)),
                    )
                  : searchQueryProvider.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (e, st) => Center(
                          child: Text(e.toString(),
                              style: const TextStyle(
                                  color: AppColors.textSecondary))),
                      data: (animes) => ListView.builder(
                        itemCount: animes.length,
                        itemBuilder: (context, index) {
                          final anime = animes[index];
                          return AnimeCard(anime: anime);
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
