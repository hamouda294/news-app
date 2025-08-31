import 'package:flutter/material.dart';
import 'package:news_app/components/category_view.dart';
import 'package:news_app/models/uperContainerModel.dart';

class UperContainer extends StatelessWidget {
  const UperContainer({required this.uperContainerModel, super.key});
  final UperContainerModel uperContainerModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (buildercontext) {
              return CategoryView(category: uperContainerModel.text);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            image: DecorationImage(
              image: AssetImage(uperContainerModel.image),
              fit: BoxFit.cover,
            ),
          ),
          width: 220,
          child: Center(
            child: Text(
              uperContainerModel.text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
