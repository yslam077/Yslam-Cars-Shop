import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:project2/data/category_model.dart';

class CategoryDetailView extends StatelessWidget {
  const CategoryDetailView({super.key, required this.category});
  final CategoryModel category;
  //Towarlary alyar
  Future<List> getProducts() async {
    final response = await Dio().get(
      'https://admin.mbium.com/api/buyer/catalog/products',
      queryParameters: {'categoryId': category.id},
    );
    //idsyna gora alyar
    final ids = [
      '${category.id}',
      for (final child in category.children) '${child.id}',
    ];
    final List all = response.data['data'];
    return all.where((p) => ids.contains('${p['category_id']}')).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List>(
        future: getProducts(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasError) {
            return Text('errror');
          }
          if (snapshot.hasData) {
            final products = snapshot.data!;
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemCount: products.length,
              itemBuilder: (BuildContext context, int index) {
                final product = products[index];
                final List media = product['productMedia'] ?? [];
                return Column(
                  children: [
                    Expanded(
                      child: media.isEmpty
                          ? const Icon(Icons.image)
                          : Image.network(media[0]['media']['thumbnail_url']),
                    ),
                    Text(product['name'], maxLines: 1),
                    Text('${product['price']}TMT'),
                  ],
                );
              },
            );
          }
          return Center(
            child: CircularProgressIndicator(color: Colors.blueAccent),
          );
        },
      ),
    );
  }
}
