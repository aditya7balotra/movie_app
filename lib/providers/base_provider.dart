import "package:flutter/material.dart";
import "package:movie_app/models/credits.dart";
import "package:movie_app/models/movie_item.dart";
import "package:movie_app/models/reviews.dart";
import "package:movie_app/services/base_service.dart";

class BaseProvider extends ChangeNotifier {
  final BaseService __service = BaseService();
  List<MovieItem> nowPlaying = [];
  List<MovieItem> popular = [];
  List<MovieItem> topRated = [];
  List<MovieItem> upcoming = [];
  List<MovieItem> trendingInWeek = [];
  Map<int, List<Reviews>> reviews = {};
  Map<int, List<Credits>> credits = {};

  Future<List<Credits>> getCredits(int id) async {
    if (credits.containsKey(id)) {
      return credits[id]!;
    }
    credits[id] = await __service.getCredits(id);
    return credits[id]!;
  }

  Future<List<Reviews>> getReviews(int id) async {
    if (reviews.containsKey(id)) {
      return reviews[id]!;
    }
    reviews[id] = await __service.getReviews(id);
    return reviews[id]!;
  }

  Future<void> updateNowPlaying() async {
    nowPlaying = await __service.getNowPlaying();
    notifyListeners();
  }

  Future<void> updatePopular() async {
    popular = await __service.getPopular();
    notifyListeners();
  }

  Future<void> updateTopRated() async {
    topRated = await __service.getTopRated();
    notifyListeners();
  }

  Future<void> updateUpcoming() async {
    upcoming = await __service.getUpcoming();
    notifyListeners();
  }

  Future<void> updateTrendingInWeek() async {
    trendingInWeek = await __service.getTrendingInWeek();
    notifyListeners();
  }

  Future<void> updateAll() async {
    await updateNowPlaying();
    await updateTopRated();
    await updateUpcoming();
    await updateTrendingInWeek();
    await updatePopular();

    notifyListeners();
  }
}
