import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/grid/item_grid.dart';

class GridWidget extends StatefulWidget {
  const GridWidget({super.key});
  @override
  State<GridWidget> createState() => _GridWidget();
}

class _GridWidget extends State<GridWidget> {
  late final products = ProductRepository().getProducts();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: ProductRepository().getProducts(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasError) {
            return Text('Maglumat tapylmady');
          }
          if (snapshot.hasData) {
            final data = snapshot.data! as List<ProductModel>;
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.7,
              ),
              itemCount: data.length,
              itemBuilder: (BuildContext context, int index) {
                return ItemGridWidget(
                  item: data[index],
                  onDelete: () {
                    setState(() {
                      data.removeAt(index);
                    });
                  },
                );
              },
            );
          }
          return CircularProgressIndicator(color: Colors.white);
        },
      ),
    );
  }
}
