import 'package:flutter/material.dart';
import 'package:news_app/components/lowerListView.dart';
import 'package:news_app/components/lower_list_view_builder.dart';
import 'package:news_app/components/uperListView.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "News",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              "Cloud",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: UperListView()),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            LowerListViewBuilder(category: "general"),
          ],
        ),
      ),
    );
  }
}
