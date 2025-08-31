import 'package:flutter/material.dart';
import 'package:news_app/components/lower_list_view_builder.dart';

class CategoryView extends StatelessWidget {
  final category;

  const CategoryView({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 24,
        backgroundColor: Colors.grey,
        shadowColor: Colors.black,
        title: Text(
          category,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [LowerListViewBuilder(category: category)],
        ),
      ),
    );
  }
}
