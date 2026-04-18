import "package:flutter/material.dart";
import "package:movie_app/screens/home/home.dart";
import "package:movie_app/screens/search/searchScreen.dart";

class NavigatorWizard extends StatefulWidget {
  @override
  State<NavigatorWizard> createState() => StateNavigatorWizard();
}

class StateNavigatorWizard extends State<NavigatorWizard> {
  int bottomTabIndex = 0;
  List<String> topBarTitles = [
    "What do you want to watch?",
    "What's the mood today?",
    "Pick up form the saved",
  ];
  late List<Widget> tabScreens;
  StateNavigatorWizard() {
    tabScreens = [
      HomeScreen(callback: moveToIndex),
      SearchScreen(),
      HomeScreen(callback: moveToIndex),
    ];
  }
  TextEditingController searchController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
  }

  void moveToIndex(int ind) {
    setState(() {
      bottomTabIndex = ind;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        title: Text(
          topBarTitles[bottomTabIndex],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(child: tabScreens[bottomTabIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomTabIndex,
        onTap: (value) {
          setState(() {
            bottomTabIndex = value;
          });
        },
        backgroundColor: Colors.grey.shade900,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        selectedItemColor: Colors.white60,
        unselectedItemColor: Colors.white54,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, color: Colors.white54),
            label: "Home",

            activeIcon: Icon(Icons.home_outlined, color: Colors.white60),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, color: Colors.white54),
            label: "Search",
            activeIcon: Icon(Icons.search_outlined, color: Colors.white60),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark, color: Colors.white54),
            label: "Saved",
            activeIcon: Icon(Icons.bookmark_outline, color: Colors.white60),
          ),
        ],
      ),
    );
  }
}
