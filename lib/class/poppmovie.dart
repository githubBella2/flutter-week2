class PopMovie {
  int id;
  String title;
  String overview;
  String vote_average;
  List? genres;
  List? casts;
  String homepage;
  String release_date;
  int runtime;

  PopMovie({
    required this.id,
    required this.title,
    required this.overview,
    required this.vote_average,
    required this.genres,
    required this.casts,
    required this.homepage,
    required this.release_date,
    required this.runtime,
  });

  factory PopMovie.fromJson(Map<String, dynamic> json) {
    return PopMovie(
      id: json['movie_id'] as int,
      title: json['title'] as String,
      overview: json['overview'] as String,
      vote_average: json['vote_average'] as String,
      genres: json['genres'],
      casts: json['casts'],
      homepage: json['homepage'] as String,
      release_date: json['release_date'] as String,
      runtime: json['runtime'] as int,
    );
  }
}
