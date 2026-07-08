import 'package:flutter/material.dart';
import 'package:flutter_news_app/api/news/fetch/news_fetch.dart';
import 'package:flutter_news_app/commons/colors.dart';
import 'package:flutter_news_app/components/news_item_component.dart';

import '../api/news/dto/news_full_response.dart';

class AllNewsScreen extends StatefulWidget {
  const AllNewsScreen({super.key});

  @override
  State<AllNewsScreen> createState() => _AllNewsScreenState();
}

class _AllNewsScreenState extends State<AllNewsScreen> {
  late Future<List<NewsFullResponse>> futureNews;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    futureNews = fetchFullNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'News App',
          style: TextStyle(
            color: ColorExtentin.textMain,
            fontWeight: FontWeight.w600,
            fontSize: 32,
          ),
        ),
        backgroundColor: ColorExtentin.main,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 32),
        child: FutureBuilder<List<NewsFullResponse>>(
          future: futureNews,
          builder: (context, snapshot) {
            if(snapshot.hasData){
              return ListView.builder(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final news = snapshot.data![index];
                    return NewsItemComponent(newsFullResponse: news);
                  }
              );
            } else if(snapshot.hasError){
              return Text('${snapshot.error}');
            }

            return const Center(
              child: CircularProgressIndicator(),
            );

          },
        ),
      ),
    );
  }
}
