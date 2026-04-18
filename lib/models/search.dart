class SearchResult {
  final int id;
  final String overview;
  final String title;

  SearchResult.fromMap({required Map<String, dynamic> map})
    : id = map["id"],
      title = map["original_title"],
      overview = map["overview"];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      "id": id,
      "original_title": title,
      "overview": overview,
    };
  }
}
