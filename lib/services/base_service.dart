import "dart:convert";

import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:movie_app/models/credits.dart";
import "package:movie_app/models/movie_item.dart";
import "package:http/http.dart" as http;
import "package:movie_app/models/reviews.dart";

class BaseService {
  String baseUrl = "api.themoviedb.org";
  final String apiKey = dotenv.env["API_KEY"]!;
  Map<String, String> get header => <String, String>{
    "accept": "application/json",
    "Authorization": "Bearer $apiKey",
  };

  Future<List<MovieItem>> __requestEndpointCategoryMovieList({
    required String unencodedPath,
  }) async {
    List<MovieItem> items = [];
    Uri url = Uri.https(baseUrl, unencodedPath);
    try {
      var response = await http.get(url, headers: header);
      if (response.statusCode != 200) {
        print("returning empty list");
        return items;
      }

      final jsonData = jsonDecode(response.body)["results"];
      if (jsonData != null) {
        for (Map<String, dynamic> data in jsonData) {
          items.add(MovieItem.fromMap(map: data));
          print("retruning movie data");
        }
      }
      return items;
    } catch (e) {
      print("some error occured");
      return [];
    }
  }

  Future<List<MovieItem>> getTrendingInWeek() async {
    return await __requestEndpointCategoryMovieList(
      unencodedPath: "3/trending/movie/week",
    );
  }

  Future<List<MovieItem>> getNowPlaying() async {
    return await __requestEndpointCategoryMovieList(
      unencodedPath: "3/movie/now_playing",
    );
  }

  Future<List<MovieItem>> getPopular() async {
    return await __requestEndpointCategoryMovieList(
      unencodedPath: "3/movie/popular",
    );
  }

  Future<List<MovieItem>> getTopRated() async {
    return await __requestEndpointCategoryMovieList(
      unencodedPath: "3/movie/top_rated",
    );
  }

  Future<List<MovieItem>> getUpcoming() async {
    return await __requestEndpointCategoryMovieList(
      unencodedPath: "3/movie/upcoming",
    );
  }

  Future<List<Credits>> getCredits(int id) async {
    List<Credits> items = [];
    Uri url = Uri.https(baseUrl, "3/movie/$id/credits");
    try {
      var response = await http.get(url, headers: header);
      if (response.statusCode != 200) {
        print("returning empty list");
        return items;
      }
      final jsonData = jsonDecode(response.body)["cast"];
      for (Map<String, dynamic> item in jsonData) {
        items.add(Credits.fromMap(map: item));
      }
      return items;
    } catch (e) {
      print("some error occured");
      return [];
    }
  }

  Future<List<Reviews>> getReviews(int id) async {
    List<Reviews> items = [];
    Uri url = Uri.https(baseUrl, "3/movie/$id/reviews");
    try {
      var response = await http.get(url, headers: header);
      if (response.statusCode != 200) {
        print("returning empty list");
        return items;
      }

      final jsonData = jsonDecode(response.body)["results"];
      print(jsonData);
      if (jsonData != null) {
        for (Map<String, dynamic> data in jsonData) {
          items.add(Reviews.fromMap(map: data));
          print("retruning movie data");
        }
      }
      return items;
    } catch (e) {
      print("some error occured");
      print(e.toString());
      return [];
    }
  }

  Future<List<MovieItem>> searchMovie(String query) async {
    List<MovieItem> results = [];
    Uri url = Uri.https(baseUrl, "3/search/movie", {"query": query});
    try {
      http.Response response = await http.get(url, headers: header);
      if (response.statusCode != 200) {
        print("empty list");
        return results;
      }
      final jsonData = jsonDecode(response.body)["results"];
      for (var data in jsonData) {
        results.add(MovieItem.fromMap(map: data));
      }
      return results;
    } catch (e) {
      print("error occurred");
      return [];
    }
  }
}
