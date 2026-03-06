import 'package:flutter/material.dart';

class AnimeViewWidget extends StatelessWidget {
  String imgUrl;
  String title;
  String rank;
  String members;
  AnimeViewWidget({super.key, required this.imgUrl, required this.title, required this.members, required this.rank,});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Image.network(imgUrl, width: 100, height: 150, fit: BoxFit.cover),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('Rank: $rank'),
                Text('Members: $members'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}