import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  final TextEditingController? controller;
  final void Function(int)? callback;
  final Future<void> Function(String)? queryCallback;
  Search({super.key, this.controller, this.callback, this.queryCallback});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      onChanged: (query) async {
        await queryCallback!(query);
      },
      keyboardType: controller == null
          ? TextInputType.none
          : TextInputType.text,
      // enabled: controller == null ? false : true,
      onTap: () {
        if (controller == null) {
          callback!(1);
        }
      },
      controller: controller,
      textStyle: WidgetStateProperty.all(TextStyle(color: Colors.white)),
      hintStyle: WidgetStateProperty.all(TextStyle(color: Colors.white24)),
      trailing: [Icon(Icons.search, color: Colors.white24, size: 32)],
      padding: WidgetStateProperty.all(EdgeInsets.only(right: 12, left: 12)),
      hintText: "Search",
      backgroundColor: WidgetStateProperty.all(Colors.grey.shade800),
    );
  }
}
