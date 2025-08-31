import 'package:flutter/material.dart';
import 'package:news_app/components/uperContainer.dart';
import 'package:news_app/models/uperContainerModel.dart';

class UperListView extends StatelessWidget {
  UperListView({super.key});

  final List<UperContainerModel> uperContainerModelList = [
    UperContainerModel(image: "assets/images/business.jpeg", text: "business"),
    UperContainerModel(
      image: "assets/images/entertaiment.jpeg",
      text: "entertainment",
    ),

    UperContainerModel(image: "assets/images/general.jpeg", text: "general"),

    UperContainerModel(image: "assets/images/health.jpeg", text: "health"),
    UperContainerModel(image: "assets/images/science.jpeg", text: "science"),
    UperContainerModel(image: "assets/images/sports.jpeg", text: "sports"),
    UperContainerModel(
      image: "assets/images/technology.jpeg",
      text: "technology",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: uperContainerModelList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return UperContainer(
            uperContainerModel: uperContainerModelList[index],
          );
        },
      ),
    );
  }
}
