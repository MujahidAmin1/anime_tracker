import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:flutter/material.dart';

class AnimeStatsCard extends StatelessWidget {
  final Anime anime;

  const AnimeStatsCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    final isAiring = anime.status?.toLowerCase().contains('airing') ?? false;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardSurfaceHigh.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Score + Popularity
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Color(0xFFEFC66C), size: 22),
                        const SizedBox(width: 4),
                        Text(
                          anime.score?.toStringAsFixed(1) ?? 'N/A',
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                    Text(
                      'GLOBAL SCORE',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1.2, color: Colors.white.withOpacity(0.45)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      anime.popularity != null ? '#${anime.popularity}' : 'N/A',
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      'POPULARITY',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1.2, color: Colors.white.withOpacity(0.45)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Season + Episodes chips
          Row(
            children: [
              if (anime.season != null && anime.year != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.calendar_month_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text('${anime.season![0].toUpperCase()}${anime.season!.substring(1).toLowerCase()} ${anime.year}',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                    ],
                  ),
                ),
              const SizedBox(width: 8),
              if (anime.episodes != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.layers_rounded, size: 16, color: AppColors.primary),
                      const SizedBox(width: 6),
                      Text('${anime.episodes} Eps',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),

          // Status badge
          if (anime.status != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(20)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                      color: isAiring ? const Color(0xFFEFC66C) : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(anime.status!.toUpperCase(),
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.4, color: Colors.white)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}