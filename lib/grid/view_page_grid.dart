import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/pages/scroll.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({
    super.key,
    required this.widget,
    required this.onTapType,
    required this.products,
    required this.onDelete,
  });
  final Widget? widget;
  final VoidCallback onTapType;
  final List<ProductModel> products;
  final void Function(ProductModel) onDelete;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              itemCount: products.length,
              itemBuilder: (context, snapshot) {
                final product = products[snapshot];
                return Container(
                  margin: const EdgeInsets.only(right: 280),
                  child: ScrollWidget(
                    product: product,
                    onDelete: () => onDelete(product),
                  ),
                );
              },
            ),
          ),
          Expanded(child: widget!),
        ],
      ),
    );
  }
}
