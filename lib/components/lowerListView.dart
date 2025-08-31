import 'package:flutter/material.dart';
import 'package:news_app/components/lowerContainer.dart';
import 'package:news_app/models/article_model.dart';

class LowerListView extends StatelessWidget {
  LowerListView({required this.articlesList});
  List<ArticleModel> articlesList = [];

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(childCount: articlesList.length, (
        context,
        index,
      ) {
        return LowerContainer(articleModel: articlesList[index]);
      }),
    );
  }
}
