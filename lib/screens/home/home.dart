import "package:flutter/material.dart";
import "package:movie_app/enums/tabType.dart";
import "package:movie_app/screens/home/widgets/movies.dart";
import "package:movie_app/screens/home/widgets/search.dart";

class HomeScreen extends StatefulWidget {
  final void Function(int)? callback;
  HomeScreen({required this.callback});
  @override
  State<HomeScreen> createState() => StateHomeScreen();
}

class StateHomeScreen extends State<HomeScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Search(controller: null, callback: widget.callback),
            SizedBox(height: 12),

            TabBar(
              tabAlignment: TabAlignment.start,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white38,
              isScrollable: true,
              indicatorColor: Colors.grey,
              splashFactory: NoSplash.splashFactory,
              dividerHeight: 0,

              tabs: [
                Tab(text: "Now playing"),
                Tab(text: "Upcoming"),
                Tab(text: "Top rated"),
                Tab(text: "Popular"),
              ],
            ),

            SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: [
                  // MovieContainer(
                  //   url:
                  //       'https://fastly.picsum.photos/id/237/200/300.jpg?hmac=TmmQSbShHz9CdQm0NkEjx1Dyh_Y984R9LpNrpvH2D_U',
                  // ),
                  Movies(targetTabType: tabType.nowPlaying),
                  Movies(targetTabType: tabType.upcoming),
                  Movies(targetTabType: tabType.topRated),
                  Movies(targetTabType: tabType.popular),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
