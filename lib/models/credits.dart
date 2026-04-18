class Credits {
  final String department;
  final int popularity;
  final String name;
  Credits.fromMap({required Map<String, dynamic> map})
    : department = map["known_for_department"],
      popularity = map["popularity"],
      name = map["original_name"].toString();
}
