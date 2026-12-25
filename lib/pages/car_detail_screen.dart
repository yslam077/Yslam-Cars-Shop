import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/bottomnavigation/car_detail_bottom.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/grid/modal.dart';
import 'package:project2/pages/car_detail_screnn2.dart';

class CarDetailScreen extends StatefulWidget {
  const CarDetailScreen({
    super.key,
    required this.product,
    required this.onDelete,
  });
  final ProductModel product;
  final VoidCallback onDelete;
  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CarDetailBottom(onTap: (int value) {}),
      appBar: AppBar(
        title: Text(
          widget.product.name,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Scaffold(
                              backgroundColor: Colors.black,
                              body: Center(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Hero(
                                        tag: widget.product,
                                        child: Image.asset(
                                          widget.product.image,
                                          height: 260,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    child: Image.asset(
                      widget.product.image,
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.product.name,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Icon(Icons.star, color: Colors.amber),
                            Text(
                              widget.product.reating.toString(),
                              style: const TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${widget.product.price} TMT',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                                size: 20,
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => DeleteWidget(
                                    title: widget.product.name,
                                    yes: () {
                                      Navigator.pop(dialogContext);
                                      Navigator.pop(context);
                                      widget.onDelete();
                                    },
                                    no: () {
                                      Navigator.pop(dialogContext);
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            CarDetailScrenn2(product: widget.product),
          ],
        ),
      ),
    );
  }
}
