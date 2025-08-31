import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class LowerContainer extends StatelessWidget {
  LowerContainer({required this.articleModel, super.key});
  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: (articleModel.image != null)
                    ? NetworkImage(articleModel.image!)
                    : AssetImage("assets/images/technology.jpeg"),
                fit: BoxFit.fill,
              ),
            ),
            height: 150,
          ),
          Text(
            articleModel.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Text(
            (articleModel.subTitle != null)
                ? articleModel.subTitle!
                : "the text is null please try again ",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
