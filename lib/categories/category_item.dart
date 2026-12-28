import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/data/category_model.dart';

class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({super.key, required this.model});
  final CategoryModel model;
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(model.name),
      children: model.children
          .map((item) => CategoryItemWidget(model: item))
          .toList(),
    );
  }
}
