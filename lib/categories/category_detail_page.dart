import 'package:flutter/material.dart';
import 'package:project2/categories/category_detail_view.dart';
import 'package:project2/data/category_model.dart';

class CategoryDetailPage extends StatelessWidget {
  const CategoryDetailPage({super.key, required this.model});
  final CategoryModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text(model.name)),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisSpacing: 2,
          crossAxisCount: 3,
        ),
        itemCount: model.children.length,
        itemBuilder: (BuildContext context, int index) {
          final category = model.children[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryDetailView(category: category),
                ),
              );
            },
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            CategoryDetailView(category: category),
                      ),
                    );
                  },
                  child: Expanded(
                    child: CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(category.thumbnail ?? ''),
                    ),
                  ),
                ),

                Text(category.name, maxLines: 1, textAlign: TextAlign.center),
              ],
            ),
          );

          /*
          CircleAvatar(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  category.thumbnail.toString(),
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.error),
                ),
                Text(
                  category.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );*/
        },
      ),
    );
  }
}
