import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';

class AnimeViewWidget extends StatelessWidget {
  bool isOngoing;
  final Anime anime;

  AnimeViewWidget({super.key, required this.anime, required this.isOngoing});

  String _formatMembers(int? count) {
    if (count == null) return 'N/A';
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(0)}K';
    return count.toString();
  }

  int? getCurrentEpisodePrecise({
    String? from,
    int? totalEpisodes,
    DateTime? now,
  }) {
    if (from == null) return null;
    final startDate = DateTime.tryParse(from)?.toUtc();
    if (startDate == null) return null;

    final currentDate = (now ?? DateTime.now()).toUtc();

    if (currentDate.isBefore(startDate)) {
      return null;
    }

    int episode = 1;
    DateTime nextEpisodeDate = startDate;

    while (currentDate.isAfter(nextEpisodeDate)) {
      if (totalEpisodes != null && episode >= totalEpisodes) break;
      nextEpisodeDate = nextEpisodeDate.add(const Duration(days: 7));
      episode++;
    }

    return episode;
  }

  @override
  Widget build(BuildContext context) {
    int? currentEp;
    if (isOngoing && anime.aired?.from != null) {
      currentEp = getCurrentEpisodePrecise(
        from: anime.aired!.from!.toIso8601String(),
        totalEpisodes: anime.episodes,
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Poster with episode badge ──
              isOngoing
                  ? Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            bottomLeft: Radius.circular(16),
                          ),
                          child: Image.network(
                            anime.images?.jpg.imageUrl ?? '',
                            width: 120,
                            height: 160,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 120,
                              height: 160,
                              color: AppColors.cardSurfaceHigh,
                              child: const Icon(
                                Icons.broken_image,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        if (isOngoing && currentEp != null)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer.withOpacity(
                                  0.85,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'EP $currentEp',
                                style: const TextStyle(
                                  color: AppColors.onPrimaryContainer,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          )
                        else if (!isOngoing && anime.episodes != null)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer.withOpacity(
                                  0.85,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'EP ${anime.episodes}',
                                style: const TextStyle(
                                  color: AppColors.onPrimaryContainer,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                      ],
                    )
                  : ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                      child: Image.network(
                        anime.images?.jpg.imageUrl ?? '',
                        width: 120,
                        height: 160,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 120,
                          height: 160,
                          color: AppColors.cardSurfaceHigh,
                          child: const Icon(
                            Icons.broken_image,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),

              // ── Info section ──
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        anime.title,
                        style: kTextStyle(fontSize: 16, isBold: true),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),

                      // Season & status
                      Text(
                        [
                          if (anime.season != null && anime.year != null)
                            '${anime.season!.toUpperCase()} ${anime.year}',
                          if (anime.episodes != null)
                            '${anime.episodes} EPISODES',
                          if (anime.status != null) anime.status!.toUpperCase(),
                        ].join('  •  '),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Score & members row
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.scoreGoldContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 14,
                                  color: AppColors.scoreGold,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  anime.score.toString(),
                                  style: const TextStyle(
                                    color: AppColors.scoreGold,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          const Icon(
                            Icons.people_outline,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${_formatMembers(anime.members)} members',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value:
                              (isOngoing &&
                                  currentEp != null &&
                                  anime.episodes != null &&
                                  anime.episodes! > 0)
                              ? (currentEp / anime.episodes!)
                              : (anime.status == 'Finished Airing'
                                    ? 1.0
                                    : 0.0),
                          minHeight: 4,
                          backgroundColor: AppColors.outlineVariant
                              .withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ── Progress indicator at bottom ──
        ],
      ),
    );
  }
}
