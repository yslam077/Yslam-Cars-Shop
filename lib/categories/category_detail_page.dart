import 'package:flutter/material.dart';
import 'package:project2/data/category_model.dart';

class CategoryDetailPage extends StatelessWidget {
  const CategoryDetailPage({super.key, required this.model});
  final CategoryModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(model.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network('http://216.250.12.16${model.image.toString()}'),
          const SizedBox(height: 16),
          Text(
            model.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Русский: ${model.nameRu}'),
          Text('English: ${model.nameEng}'),
          const SizedBox(height: 8),
          Text(model.seoDescription ?? 'Tekst yok'),
        ],
      ),
    );
  }
}
