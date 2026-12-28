import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/categories/category_grid_variant.dart';
import 'package:project2/categories/category_item.dart';
import 'package:project2/data/category_model.dart';
import 'package:project2/data/product_data.dart';

class CategoriesWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoriesWidget> createState() => _CategoriesWidgetState();
}

class _CategoriesWidgetState extends State<CategoriesWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ProductRepository().getCategories(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.hasError) {
          return Text('error');
        }
        if (snapshot.hasData) {
          final categories = snapshot.data! as List<CategoryModel>;

          return CategoryGridVariant(categories: categories);
        }

        return Center(child: CircularProgressIndicator(color: Colors.red));
      },
    );
  }
}
