import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_item.dart';
import 'package:movie_app/services/base_service.dart';

class SearchProvider extends ChangeNotifier {
  final BaseService __service = BaseService();
  List<MovieItem> searches = [];
  Future<void> updateSearches(String query) async {
    searches = await __service.searchMovie(query);
    notifyListeners();
  }
}
