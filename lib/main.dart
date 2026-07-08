import 'package:flutter/material.dart';
import 'package:flutter_news_app/screens/all_news.dart';
import 'package:flutter_news_app/screens/news_screen.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MaterialApp.router(
        title: 'News App',
    routerConfig: router(),
      )
    );
  }

  GoRouter router () {
    return GoRouter(
        initialLocation: '/',
        routes : [
          GoRoute(path: '/',
          builder: (context, state) => const AllNewsScreen(),
            routes: [
              GoRoute(path: 'news/:id',
              builder: (context, state) => NewsScreen(newsId: int.parse(state.pathParameters['id']!)),
              )
            ]
          ),


        ]
    );
  }
}
