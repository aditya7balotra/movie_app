class Reviews {
  final String author;
  final String content;
  Reviews({required this.author, required this.content});

  Reviews.fromMap({required Map<String, dynamic> map})
    : author = map["author"],
      content = map["content"];

  Map<String, dynamic> toMap() {
    return <String, String>{"author": author, "content": content};
  }
}
