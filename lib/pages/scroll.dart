import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/grid/modal.dart';

class ScrollWidget extends StatefulWidget {
  const ScrollWidget({
    super.key,
    required this.product,
    required this.onDelete,
  });

  final ProductModel product;
  final VoidCallback onDelete;

  @override
  State<ScrollWidget> createState() => _ScrollWidgetState();
}

class _ScrollWidgetState extends State<ScrollWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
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
              height: 150,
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
    );
  }
}
