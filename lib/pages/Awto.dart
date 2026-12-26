import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/pages/car_detail_screen.dart';

class AwtoWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    late final products = ProductRepository().getProducts();

    return Scaffold(
      body: FutureBuilder(
        future: products,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasError) {
            return Text('maglumat tapylmady');
          }
          if (!snapshot.hasData) {
            return const CircularProgressIndicator(color: Colors.white);
          }
          final data = snapshot.data! as List<ProductModel>;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (BuildContext context, int index) {
              final product = data[index];
              return Padding(
                padding: EdgeInsets.all(3),
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CarDetailScreen(
                              product: product,
                              onDelete: () {},
                            ),
                          ),
                        );
                      },
                      child: ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            product.image,
                            fit: BoxFit.cover,
                            height: 56,
                            width: 70,
                          ),
                        ),
                        title: Text(
                          product.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${product.price}TMT',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            Text(product.reating.toString()),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
