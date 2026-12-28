import 'package:flutter/material.dart';
import 'package:project2/data/category_model.dart';

class CategoryDetailPage extends StatelessWidget {
  const CategoryDetailPage({super.key, required this.model});
  final CategoryModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(model.name)),
      body: Center(child: Text(model.name)),
    );
  }
}
