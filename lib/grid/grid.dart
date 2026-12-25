import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/grid/item_grid.dart';
import 'package:project2/pages/scroll.dart';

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
        future: products,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasError) {
            return const Text('Maglumat tapylmady');
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data! as List<ProductModel>;

          return Column(
            children: [
              // СВЕРХУ: прокрутка влево-вправо
              SizedBox(
                height: 290,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(8),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final product = data[index];
                    return Container(
                      width: 300,
                      margin: const EdgeInsets.only(right: 10),
                      child: ScrollWidget(
                        product: product,
                        onDelete: () => setState(() => data.remove(product)),
                      ),
                    );
                  },
                ),
              ),
              // СНИЗУ: карточки
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final product = data[index];
                    return ItemGridWidget(
                      item: product,
                      onDelete: () => setState(() => data.remove(product)),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
