import 'package:flutter/material.dart';
import 'package:movie_app/providers/search_provider.dart';
import 'package:movie_app/screens/details/movieDetail.dart';
import 'package:movie_app/screens/home/widgets/search.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<SearchScreen> createState() => StateSearchScreen();
}

class StateSearchScreen extends State<SearchScreen> {
  bool loading = false;
  TextEditingController searchController = TextEditingController();

  setLoading(bool value) {
    setState(() {
      loading = value;
    });
  }

  @override
  dispose() {
    super.dispose();
    searchController.dispose();
  }

  Future<void> searchQuery(String query) async {
    setLoading(true);
    await context.read<SearchProvider>().updateSearches(query);
    setLoading(false);
  }

  @override
  Widget build(BuildContext context) {
    SearchProvider provider = context.watch<SearchProvider>();
    return Padding(
      padding: EdgeInsetsGeometry.all(12),
      child: Column(
        children: [
          Search(controller: searchController, queryCallback: searchQuery),
          SizedBox(height: 32),
          loading == false
              ? Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 12,
                      children: provider.searches
                          .map(
                            (e) => GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MovieDetail(movieItem: e),
                                  ),
                                );
                              },
                              child: Card(
                                elevation: 12,
                                shadowColor: Colors.grey.shade700,

                                color: Colors.grey.shade800,
                                child: Padding(
                                  padding: EdgeInsetsGeometry.all(12),
                                  child: Column(
                                    spacing: 6,
                                    children: [
                                      Text(
                                        e.title,
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        e.overview,
                                        maxLines: 2,
                                        style: TextStyle(
                                          color: Colors.white54,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                )
              : CircularProgressIndicator(color: Colors.white),
        ],
      ),
    );
  }
}
