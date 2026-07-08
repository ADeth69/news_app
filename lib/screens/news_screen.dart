import 'package:flutter/material.dart';
import 'package:flutter_news_app/api/news/dto/news_full_response.dart';
import 'package:flutter_news_app/api/news/fetch/news_fetch.dart';
import 'package:flutter_news_app/commons/colors.dart';

class NewsScreen extends StatefulWidget {
  final int newsId;

  const NewsScreen({super.key, required this.newsId});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<NewsFullResponse> futureNews;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    futureNews = fetchFullNewsById(widget.newsId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: FutureBuilder<NewsFullResponse>(
          future: futureNews,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Text(
                snapshot.data!.newsResponse.title,
                style: TextStyle(
                  color: ColorExtentin.textMain,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              );
            }
            return Text(
              snapshot.data!.newsResponse.title,
              style: TextStyle(
                color: ColorExtentin.textMain,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            );
          },
        ),
        backgroundColor: ColorExtentin.main,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        child: FutureBuilder<NewsFullResponse>(
          future: futureNews,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              final newsResponse = snapshot.data!;
              return ListView(
                children: [
                  Container(
                    padding: EdgeInsets.only(top: 24, bottom: 16),
                    child: Text(
                      newsResponse.newsResponse.title,
                      style: TextStyle(
                        color: ColorExtentin.textMain,
                        fontWeight: FontWeight.w600,
                        fontSize: 32,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                    '${newsResponse.userResponse.name} ·  ${newsResponse.userResponse.email}',
                      style: TextStyle(
                        color: ColorExtentin.textSecond,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                    child: Text(
                      '${newsResponse.newsResponse.body}',
                      style: TextStyle(
                        color: ColorExtentin.textMain,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  )
                ],
              );
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
