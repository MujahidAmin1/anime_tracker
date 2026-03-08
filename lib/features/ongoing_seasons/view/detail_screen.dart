import 'package:anime_tracker/models/anime.dart';
import 'package:anime_tracker/util/kTextStyle.dart';
import 'package:flutter/material.dart';

class AnimeDetailScreen extends StatelessWidget {
  final Anime anime;
  const AnimeDetailScreen({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(anime.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(anime.images!.jpg.imageUrl!, scale: 1.5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 18),
                        Text(
                          anime.title,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 19),
                        ),
                        anime.titleJapanese != null ? Text(anime.titleJapanese!) : Text("No Japanese Title"),
                        Text("Status: ${anime.status!}"),
                        Text("Episode count: ${anime.episodes}"),
                        Text("Score: ${anime.score}/10"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          anime.genres!.map((demo) => Text(demo.name!)).toList().isEmpty ? Text("No genre info") : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text('Genres', style: kTextStyle(fontSize: 20, isBold: true),),
              ...anime.genres!.map((demo) => Text(demo.name!))
            ],
          ),
          SizedBox(height: 20),
          Text('Synopsis', style: kTextStyle(fontSize: 20, isBold: true),),
          Text(anime.synopsis!),
           
          ],
        ),
      ),
    );
  }
}
