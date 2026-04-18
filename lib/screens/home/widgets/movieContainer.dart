import 'package:flutter/material.dart';
import 'package:movie_app/models/movie_item.dart';
import 'package:movie_app/screens/details/movieDetail.dart';

class MovieContainer extends StatelessWidget {
  final MovieItem movieItem;
  MovieContainer({required this.movieItem});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetail(movieItem: movieItem),
          ),
        );
      },
      child: SizedBox(
        width: 100,
        height: 140,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.network(
            movieItem.image,
            fit: BoxFit.fill,
            loadingBuilder: (context, child, progress) {
              if (progress == null) {
                return child;
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
            errorBuilder: (context, error, stack) {
              return Icon(Icons.error, color: Colors.red);
            },
          ),
        ),
      ),
    );
  }
}
