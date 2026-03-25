import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';

import '../../../models/anime.dart';

class AnimeCard extends StatelessWidget {
  final Anime anime;
  const AnimeCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Poster image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Image.network(
              anime.images?.jpg?.imageUrl ?? '',
              width: 100,
              height: 140,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                width: 100,
                height: 140,
                color: AppColors.cardSurfaceHigh,
                child: const Icon(Icons.broken_image,
                    color: AppColors.textSecondary),
              ),
            ),
          ),

          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    anime.title,
                    style: kTextStyle(
                      fontSize: 15,
                      isBold: true,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Episodes & Season row
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _Chip(
                        icon: Icons.play_circle_outline,
                        label: '${anime.episodes ?? '?'} eps',
                      ),
                      if (anime.season != null)
                        _Chip(
                          icon: Icons.calendar_today_outlined,
                          label: '${anime.season} ${anime.year ?? ''}',
                        ),
                      if (anime.score != null)
                        _Chip(
                          icon: Icons.star,
                          label: anime.score.toString(),
                          color: AppColors.scoreGold,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const _Chip({required this.icon, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color ?? AppColors.textSecondary),
        const SizedBox(width: 3),
        Text(
          label,
          style: kTextStyle(
              fontSize: 12,
              fontColor: color ?? AppColors.textSecondary),
        ),
      ],
    );
  }
}