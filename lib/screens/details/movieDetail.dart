import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_item.dart';
import 'package:movie_app/models/reviews.dart';
import 'package:movie_app/providers/base_provider.dart';
import 'package:movie_app/screens/details/widgets/reviews.dart';
import 'package:movie_app/screens/home/widgets/movieContainer.dart';
import 'package:provider/provider.dart';

class MovieDetail extends StatefulWidget {
  final MovieItem movieItem;
  MovieDetail({required this.movieItem});
  @override
  State<MovieDetail> createState() => StateMovieDetail();
}

class StateMovieDetail extends State<MovieDetail> {
  bool loading = false;
  List<Reviews> reviews = [];

  void setLoading(bool value) {
    setState(() {
      loading = value;
    });
  }

  Future<void> loadReviews() async {
    setLoading(true);
    reviews = await context.read<BaseProvider>().getReviews(
      widget.movieItem.id,
    );
    setLoading(false);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.grey.shade900,
          appBar: AppBar(
            backgroundColor: Colors.grey.shade900,
            actionsPadding: EdgeInsets.only(right: 22),
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back, color: Colors.white),
            ),
            title: Text(
              "Details",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            actions: [
              Icon(Icons.bookmark_outline, color: Colors.white, size: 28),
            ],
          ),
          body: Column(
            spacing: 12,
            children: [
              SizedBox(
                height: 268,
                child: Stack(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 180,
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(22),
                            bottomRight: Radius.circular(22),
                          ),
                          child: Image.network(
                            widget.movieItem.image,
                            fit: BoxFit.fill,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) {
                                return child;
                              } else {
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white60,
                                  ),
                                );
                              }
                            },
                            errorBuilder: (context, error, stack) {
                              return Icon(Icons.error, color: Colors.red);
                            },
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      left: 32,
                      child: MovieContainer(movieItem: widget.movieItem),
                    ),

                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: SizedBox(
                        height: 80,
                        width: MediaQuery.of(context).size.width - 32 - 100,
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Center(
                            child: Text(
                              overflow: TextOverflow.fade,
                              widget.movieItem.title,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                spacing: 12,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    spacing: 4,
                    children: [
                      Icon(Icons.calendar_today, color: Colors.white54),
                      Text(
                        widget.movieItem.releaseDate.substring(0, 4),
                        style: TextStyle(color: Colors.white54),
                      ),
                    ],
                  ),
                ],
              ),

              TabBar(
                onTap: (value) async {
                  if (value == 1) {
                    // for reviews
                    await loadReviews();
                  } else if (value == 2) {
                    // for cast
                  }
                },
                dividerHeight: 0,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white54,
                indicatorColor: Colors.white,
                tabs: [Text("About"), Text("Reviews"), Text("Cast")],
              ),

              Expanded(
                child: Padding(
                  padding: EdgeInsetsGeometry.all(12),
                  child: TabBarView(
                    children: [
                      SingleChildScrollView(
                        child: Text(
                          widget.movieItem.overview,
                          style: TextStyle(color: Colors.white, wordSpacing: 6),
                        ),
                      ),
                      SingleChildScrollView(
                        child: loading
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : SingleChildScrollView(
                                child: Column(
                                  children: reviews
                                      .map(
                                        (e) => ReviewsContainer(
                                          author: e.author,
                                          content: e.content,
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                      ),
                      Text("cast"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
