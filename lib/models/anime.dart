class Anime {
  int malId;
  String? url;               // nullable
  Images? images;            // nullable
  Trailer? trailer;          // nullable
  bool approved;
  List<Title>? titles;
  String title;
  String? titleEnglish;
  String? titleJapanese;
  List<String>? titleSynonyms;
  String? type;
  String? source;
  int? episodes;
  String? status;
  bool airing;
  Aired? aired;
  String? duration;
  String? rating;
  double? score;
  int? scoredBy;
  int? rank;
  int? popularity;
  int? members;
  int? favorites;
  String? synopsis;
  String? background;
  String? season;
  int? year;
  Broadcast? broadcast;
  List<Producer>? producers;
  List<dynamic>? licensors;
  List<Studio>? studios;
  List<Genre>? genres;
  List<dynamic>? explicitGenres;
  List<Genre>? themes;
  List<Genre>? demographics;

  Anime({
    required this.malId,
    this.url,
    this.images,
    this.trailer,
    required this.approved,
    this.titles,
    required this.title,
    this.titleEnglish,
    this.titleJapanese,
    this.titleSynonyms,
    this.type,
    this.source,
    this.episodes,
    this.status,
    required this.airing,
    this.aired,
    this.duration,
    this.rating,
    this.score,
    this.scoredBy,
    this.rank,
    this.popularity,
    this.members,
    this.favorites,
    this.synopsis,
    this.background,
    this.season,
    this.year,
    this.broadcast,
    this.producers,
    this.licensors,
    this.studios,
    this.genres,
    this.explicitGenres,
    this.themes,
    this.demographics,
  });

  factory Anime.fromJson(Map<String, dynamic> json) => Anime(
        malId: json['mal_id'] ?? 0,
        url: json['url'],
        images: json['images'] != null ? Images.fromJson(json['images']) : null,
        trailer: json['trailer'] != null ? Trailer.fromJson(json['trailer']) : null,
        approved: json['approved'] ?? false,
        titles: json['titles'] != null
            ? List<Title>.from(json['titles'].map((x) => Title.fromJson(x)))
            : [],
        title: json['title'] ?? "No title",
        titleEnglish: json['title_english'],
        titleJapanese: json['title_japanese'],
        titleSynonyms: json['title_synonyms'] != null
            ? List<String>.from(json['title_synonyms'])
            : [],
        type: json['type'],
        source: json['source'],
        episodes: json['episodes'],
        status: json['status'],
        airing: json['airing'] ?? false,
        aired: json['aired'] != null ? Aired.fromJson(json['aired']) : null,
        duration: json['duration'],
        rating: json['rating'],
        score: json['score'] != null ? (json['score'] as num).toDouble() : null,
        scoredBy: json['scored_by'],
        rank: json['rank'],
        popularity: json['popularity'],
        members: json['members'],
        favorites: json['favorites'],
        synopsis: json['synopsis'],
        background: json['background'],
        season: json['season'],
        year: json['year'],
        broadcast: json['broadcast'] != null ? Broadcast.fromJson(json['broadcast']) : null,
        producers: json['producers'] != null
            ? List<Producer>.from(json['producers'].map((x) => Producer.fromJson(x)))
            : [],
        licensors: json['licensors'],
        studios: json['studios'] != null
            ? List<Studio>.from(json['studios'].map((x) => Studio.fromJson(x)))
            : [],
        genres: json['genres'] != null
            ? List<Genre>.from(json['genres'].map((x) => Genre.fromJson(x)))
            : [],
        explicitGenres: json['explicit_genres'],
        themes: json['themes'] != null
            ? List<Genre>.from(json['themes'].map((x) => Genre.fromJson(x)))
            : [],
        demographics: json['demographics'] != null
            ? List<Genre>.from(json['demographics'].map((x) => Genre.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
      'mal_id': malId,
      'url': url,
      'images': images?.toJson(),
      'trailer': trailer?.toJson(),
      'approved': approved,
      'titles': titles != null
          ? List<dynamic>.from(titles!.map((x) => x.toJson()))
          : [],
      'title': title,
      'title_english': titleEnglish,
      'title_japanese': titleJapanese,
      'title_synonyms': titleSynonyms != null ? List<dynamic>.from(titleSynonyms!) : [],
      'type': type,
      'source': source,
      'episodes': episodes,
      'status': status,
      'airing': airing,
      'aired': aired?.toJson(),
      'duration': duration,
      'rating': rating,
      'score': score,
      'scored_by': scoredBy,
      'rank': rank,
      'popularity': popularity,
      'members': members,
      'favorites': favorites,
      'synopsis': synopsis,
      'background': background,
      'season': season,
      'year': year,
      'broadcast': broadcast?.toJson(),
      'producers': producers != null
          ? List<dynamic>.from(producers!.map((x) => x.toJson()))
          : [],
      'licensors': licensors,
      'studios': studios != null
          ? List<dynamic>.from(studios!.map((x) => x.toJson()))
          : [],
      'genres': genres != null
          ? List<dynamic>.from(genres!.map((x) => x.toJson()))
          : [],
      'explicit_genres': explicitGenres,
      'themes': themes != null
          ? List<dynamic>.from(themes!.map((x) => x.toJson()))
          : [],
      'demographics': demographics != null
          ? List<dynamic>.from(demographics!.map((x) => x.toJson()))
          : [],
    };
    
}
// ---------- Nested Classes (nullable where appropriate) ----------

class Images {
  ImageType jpg;
  ImageType webp;

  Images({required this.jpg, required this.webp});

  factory Images.fromJson(Map<String, dynamic> json) => Images(
        jpg: ImageType.fromJson(json['jpg']),
        webp: ImageType.fromJson(json['webp']),
      );

  Map<String, dynamic> toJson() => {
        'jpg': jpg.toJson(),
        'webp': webp.toJson(),
      };
}

class ImageType {
  String? imageUrl;
  String? smallImageUrl;
  String? largeImageUrl;

  ImageType({
    this.imageUrl,
    this.smallImageUrl,
    this.largeImageUrl,
  });

  factory ImageType.fromJson(Map<String, dynamic> json) => ImageType(
        imageUrl: json['image_url'],
        smallImageUrl: json['small_image_url'],
        largeImageUrl: json['large_image_url'],
      );

  Map<String, dynamic> toJson() => {
        'image_url': imageUrl,
        'small_image_url': smallImageUrl,
        'large_image_url': largeImageUrl,
      };
}

class Trailer {
  String? youtubeId;
  String? url;
  String? embedUrl;
  TrailerImages? images;

  Trailer({
    this.youtubeId,
    this.url,
    this.embedUrl,
    this.images,
  });

  factory Trailer.fromJson(Map<String, dynamic> json) => Trailer(
        youtubeId: json['youtube_id'],
        url: json['url'],
        embedUrl: json['embed_url'],
        images: json['images'] != null ? TrailerImages.fromJson(json['images']) : null,
      );

  Map<String, dynamic> toJson() => {
        'youtube_id': youtubeId,
        'url': url,
        'embed_url': embedUrl,
        'images': images?.toJson(),
      };
}

class TrailerImages {
  String? imageUrl;
  String? smallImageUrl;
  String? mediumImageUrl;
  String? largeImageUrl;
  String? maximumImageUrl;

  TrailerImages({
    this.imageUrl,
    this.smallImageUrl,
    this.mediumImageUrl,
    this.largeImageUrl,
    this.maximumImageUrl,
  });

  factory TrailerImages.fromJson(Map<String, dynamic> json) => TrailerImages(
        imageUrl: json['image_url'],
        smallImageUrl: json['small_image_url'],
        mediumImageUrl: json['medium_image_url'],
        largeImageUrl: json['large_image_url'],
        maximumImageUrl: json['maximum_image_url'],
      );

  Map<String, dynamic> toJson() => {
        'image_url': imageUrl,
        'small_image_url': smallImageUrl,
        'medium_image_url': mediumImageUrl,
        'large_image_url': largeImageUrl,
        'maximum_image_url': maximumImageUrl,
      };
}

class Title {
  String? type;
  String? title;

  Title({this.type, this.title});

  factory Title.fromJson(Map<String, dynamic> json) => Title(
        type: json['type'],
        title: json['title'],
      );

  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
      };
}

class Aired {
  DateTime? from;
  DateTime? to;
  AiredProp? prop;
  String? string;

  Aired({this.from, this.to, this.prop, this.string});

  factory Aired.fromJson(Map<String, dynamic> json) => Aired(
        from: json['from'] != null ? DateTime.parse(json['from']) : null,
        to: json['to'] != null ? DateTime.parse(json['to']) : null,
        prop: json['prop'] != null ? AiredProp.fromJson(json['prop']) : null,
        string: json['string'],
      );

  Map<String, dynamic> toJson() => {
        'from': from?.toIso8601String(),
        'to': to?.toIso8601String(),
        'prop': prop?.toJson(),
        'string': string,
      };
}

class AiredProp {
  DatePart? from;
  DatePart? to;

  AiredProp({this.from, this.to});

  factory AiredProp.fromJson(Map<String, dynamic> json) => AiredProp(
        from: json['from'] != null ? DatePart.fromJson(json['from']) : null,
        to: json['to'] != null ? DatePart.fromJson(json['to']) : null,
      );

  Map<String, dynamic> toJson() => {
        'from': from?.toJson(),
        'to': to?.toJson(),
      };
}

class DatePart {
  int? day;
  int? month;
  int? year;

  DatePart({this.day, this.month, this.year});

  factory DatePart.fromJson(Map<String, dynamic> json) => DatePart(
        day: json['day'],
        month: json['month'],
        year: json['year'],
      );

  Map<String, dynamic> toJson() => {
        'day': day,
        'month': month,
        'year': year,
      };
}

class Broadcast {
  String? day;
  String? time;
  String? timezone;
  String? string;

  Broadcast({this.day, this.time, this.timezone, this.string});

  factory Broadcast.fromJson(Map<String, dynamic> json) => Broadcast(
        day: json['day'],
        time: json['time'],
        timezone: json['timezone'],
        string: json['string'],
      );

  Map<String, dynamic> toJson() => {
        'day': day,
        'time': time,
        'timezone': timezone,
        'string': string,
      };
}

class Producer {
  int? malId;
  String? type;
  String? name;
  String? url;

  Producer({this.malId, this.type, this.name, this.url});

  factory Producer.fromJson(Map<String, dynamic> json) => Producer(
        malId: json['mal_id'],
        type: json['type'],
        name: json['name'],
        url: json['url'],
      );

  Map<String, dynamic> toJson() => {
        'mal_id': malId,
        'type': type,
        'name': name,
        'url': url,
      };
}

class Studio {
  int? malId;
  String? type;
  String? name;
  String? url;

  Studio({this.malId, this.type, this.name, this.url});

  factory Studio.fromJson(Map<String, dynamic> json) => Studio(
        malId: json['mal_id'],
        type: json['type'],
        name: json['name'],
        url: json['url'],
      );

  Map<String, dynamic> toJson() => {
        'mal_id': malId,
        'type': type,
        'name': name,
        'url': url,
      };
}

class Genre {
  int? malId;
  String? type;
  String? name;
  String? url;

  Genre({this.malId, this.type, this.name, this.url});

  factory Genre.fromJson(Map<String, dynamic> json) => Genre(
        malId: json['mal_id'],
        type: json['type'],
        name: json['name'],
        url: json['url'],
      );

  Map<String, dynamic> toJson() => {
        'mal_id': malId,
        'type': type,
        'name': name,
        'url': url,
      };
}