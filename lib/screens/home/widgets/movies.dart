import 'package:flutter/material.dart';
import 'package:movie_app/enums/tabType.dart';
import 'package:movie_app/models/movie_item.dart';
import 'package:movie_app/screens/home/widgets/movieContainer.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/providers/base_provider.dart';

class Movies extends StatefulWidget {
  final tabType targetTabType;
  Movies({super.key, required this.targetTabType});
  @override
  State<Movies> createState() => StateMovies();
}

class StateMovies extends State<Movies> with AutomaticKeepAliveClientMixin {
  bool loading = false;
  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  bool get wantKeepAlive => true;

  List<MovieItem> _resolveData(BaseProvider provider) {
    if (widget.targetTabType == tabType.nowPlaying) {
      return provider.nowPlaying;
    } else if (widget.targetTabType == tabType.upcoming) {
      return provider.upcoming;
    } else if (widget.targetTabType == tabType.topRated) {
      return provider.topRated;
    } else {
      return provider.popular;
    }
  }

  Future<void> fetchData() async {
    setLoading(true);
    if (widget.targetTabType == tabType.nowPlaying) {
      await context.read<BaseProvider>().updateNowPlaying();
    } else if (widget.targetTabType == tabType.upcoming) {
      await context.read<BaseProvider>().updateUpcoming();
    } else if (widget.targetTabType == tabType.topRated) {
      await context.read<BaseProvider>().updateTopRated();
    } else {
      await context.read<BaseProvider>().updatePopular();
    }
    setLoading(false);
  }

  void setLoading(bool setValue) {
    setState(() {
      loading = setValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final data = context.select<BaseProvider, List<MovieItem>>(
      (value) => _resolveData(value),
    );
    return loading
        ? Center(child: CircularProgressIndicator())
        : RefreshIndicator(
            onRefresh: () async {
              await fetchData();
            },
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Wrap(
                runSpacing: 18,
                spacing: 12,
                children: data.isEmpty
                    ? [
                        SizedBox(
                          height: MediaQuery.of(context).size.height,
                          width: double.infinity,
                          child: Center(
                            child: Text(
                              "Pull to refresh",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ]
                    : data
                          .map((item) => MovieContainer(movieItem: item))
                          .toList(),
              ),
            ),
          );
  }
}
