import 'package:flutter/material.dart';
import 'package:project2/data/category_model.dart';

class CategoryDetailView extends StatefulWidget {
  const new({super.key, required this.widget});
  final CategoryModel widget;

  @override
  State<CategoryDetailView> createState() => _CategoryDetailViewState();
}

class _CategoryDetailViewState extends State<CategoryDetailView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(widget.widget.name)));
  }
}
