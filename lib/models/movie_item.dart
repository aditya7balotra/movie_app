class MovieItem {
  final String title;
  final int id;
  final String image;
  final String overview;
  final String releaseDate;
  final List<dynamic> genre; // Note: change to List<String>
  final String language;

  MovieItem.fromMap({required Map<String, dynamic> map})
    : title = map["title"],
      id = map["id"],
      image = "https://image.tmdb.org/t/p/w500${map["poster_path"]}",
      overview = map["overview"],
      releaseDate = map["release_date"],
      genre = map["genre_ids"],
      language = map["original_language"];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "title": title,
      "id": id,
      "poster_path": image,
      "overview": overview,
      "release_date": releaseDate,
      "genre_ids": genre,
      "original_language": language,
    };
  }
}
