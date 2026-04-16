import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/article_viewmodel.dart';
import 'views/home_screen.dart';
import 'views/detail_screen.dart';
import 'views/favorite_screen.dart';
import 'models/article_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ArticleViewModel(),
      child: MaterialApp(
        title: 'News App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/favorites': (context) => FavoriteScreen(),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/detail') {
            final article = settings.arguments as Article;
            return MaterialPageRoute(
              builder: (_) => DetailScreen(article: article),
            );
          }
          return null;
        },
      ),
    );
  }
}