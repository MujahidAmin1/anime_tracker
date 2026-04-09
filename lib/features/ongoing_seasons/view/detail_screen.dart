import 'package:anime_tracker/core/mycolors.dart';
import 'package:anime_tracker/features/widgets/inner-detail-card.dart';
import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class AnimeDetailScreen extends StatelessWidget {
  final Anime anime;
  const AnimeDetailScreen({super.key, required this.anime});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDeepest,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 600,
            pinned: false,
            backgroundColor: AppColors.background.withOpacity(0.7),
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: AppColors.primary),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(
                left: 12,
                bottom: 20,
                right: 12,
              ),
              title: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: double.infinity),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      children: anime.genres!
                          .map(
                            (gen) => Container(
                              margin: const EdgeInsets.all(3),
                              padding: const EdgeInsets.symmetric(
                                vertical: 3,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: AppColors.primary.withOpacity(0.4),
                              ),
                              child: Text(
                                gen.name!,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                    Text(anime.title, style: kTextStyle(fontSize: 18)),
                  ],
                ),
              ),
              background: Stack(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 600,
                    child: Image.network(
                      anime.images?.jpg.largeImageUrl ?? '',
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            Container(color: AppColors.cardSurfaceHigh),
                            Center(
                              child: CircularProgressIndicator(
                                value:
                                    loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            ),
                          ],
                        );
                      },
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.cardSurfaceHigh,
                        child: const Icon(
                          Icons.broken_image,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.4, 1.0],
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            sliver: SliverList.list(
              children: [
                AnimeStatsCard(anime: anime),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Synopsis",
                      style: kTextStyle(
                        fontSize: 23,
                        fontColor: AppColors.primaryContainer,
                        isBold: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  anime.synopsis!,
                  style: kTextStyle(fontColor: AppColors.onPrimaryContainer),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Trailer",
                      style: kTextStyle(
                        fontSize: 23,
                        fontColor: AppColors.primaryContainer,
                        isBold: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TrailerPlayer(embedUrl: anime.trailer!.embedUrl!),
                const SizedBox(height: 9),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String? extractYoutubeId(String? embedUrl) {
  if (embedUrl == null) return null;

  final uri = Uri.tryParse(embedUrl);
  if (uri == null) return null;

  final segments = uri.pathSegments;
  final embedIndex = segments.indexOf('embed');

  if (embedIndex != -1 && embedIndex + 1 < segments.length) {
    return segments[embedIndex + 1];
  }

  return null;
}

class TrailerPlayer extends StatelessWidget {
  final String? embedUrl;

  const TrailerPlayer({super.key, required this.embedUrl});

  Future<void> _openTrailer(String videoId) async {
    final uri = Uri.parse('https://www.youtube.com/watch?v=$videoId');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final videoId = extractYoutubeId(embedUrl);

    if (videoId == null) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('No trailer available')),
      );
    }

    return GestureDetector(
      onTap: () => _openTrailer(videoId),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black.withOpacity(0.3),
            ),
          ),
          const Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
        ],
      ),
    );
  }
}
