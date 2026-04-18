import 'package:flutter/material.dart';

class ReviewsContainer extends StatelessWidget {
  final String author;
  final String content;
  ReviewsContainer({required this.author, required this.content});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(12),
      // color: Colors.grey.shade700,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(author, style: TextStyle(color: Colors.white70)),
          Text(content, style: TextStyle(color: Colors.white)),
          Divider(),
        ],
      ),
    );
  }
}
