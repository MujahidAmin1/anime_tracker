import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';

class AnimeDetailScreen extends StatelessWidget {
  final Anime anime;
  const AnimeDetailScreen({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        iconTheme: const IconThemeData(color: AppColors.textOnSurfaceVariant),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(anime.images!.jpg.imageUrl!, scale: 1.5),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        Text(
                          anime.title,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: kTextStyle(fontSize: 19, isBold: true),
                        ),
                        const SizedBox(height: 4),
                        anime.titleJapanese != null
                            ? Text(anime.titleJapanese!,
                                style: const TextStyle(color: AppColors.textSecondary))
                            : Text("No Japanese Title",
                                style: const TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(height: 8),
                        Text("Status: ${anime.status!}",
                            style: const TextStyle(color: AppColors.textOnSurfaceVariant)),
                        Text("Season: ${anime.season}",
                            style: const TextStyle(color: AppColors.textOnSurfaceVariant)),
                        Text("Episode count: ${anime.episodes}",
                            style: const TextStyle(color: AppColors.textOnSurfaceVariant)),
                        Text("Score: ${anime.score}/10",
                            style: TextStyle(color: AppColors.scoreGold)),
                        Text("Studio: ${anime.studios}",
                            style: const TextStyle(color: AppColors.textOnSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            anime.genres!.map((demo) => Text(demo.name!)).toList().isEmpty
                ? Text("No genre info",
                    style: const TextStyle(color: AppColors.textSecondary))
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Text('Genres',
                          style: kTextStyle(fontSize: 20, isBold: true)),
                      ...anime.genres!.map((demo) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.primaryContainer,
                            ),
                            child: Text(demo.name!,
                                style: const TextStyle(
                                    color: AppColors.onPrimaryContainer,
                                    fontSize: 13)),
                          ))
                    ],
                  ),
            const SizedBox(height: 20),
            Text('Synopsis', style: kTextStyle(fontSize: 20, isBold: true)),
            const SizedBox(height: 8),
            Text(anime.synopsis!,
                style: const TextStyle(
                    color: AppColors.textSecondary, height: 1.5)),
            const SizedBox(height: 12),
            Text("Aired from ${anime.aired!.from!} to ${anime.aired!.to}",
                style: const TextStyle(color: AppColors.textOnSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}
