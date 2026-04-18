import "package:flutter/material.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:movie_app/providers/base_provider.dart";
import "package:movie_app/providers/search_provider.dart";
import "package:movie_app/screens/navigator.dart";
import "package:provider/provider.dart";

void main() async {
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BaseProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
      ],
      child: MovieApp(),
    ),
  );
}

class MovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NavigatorWizard());
  }
}
