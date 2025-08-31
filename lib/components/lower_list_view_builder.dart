import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/components/lowerListView.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';

class LowerListViewBuilder extends StatefulWidget {
  final String category;

  const LowerListViewBuilder({super.key, required this.category});

  @override
  State<LowerListViewBuilder> createState() => _LowerListViewBuilderState();
}

class _LowerListViewBuilderState extends State<LowerListViewBuilder> {
  var future;
  @override
  @override
  void initState() {
    future = NewsService(Dio()).getTopHeadlines(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return LowerListView(articlesList: snapshot.data!);
        } else if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Text(
                "obbs there was an error , please try later",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          );
        } else {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(100),
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }
        //
      },
    );
  }
}
