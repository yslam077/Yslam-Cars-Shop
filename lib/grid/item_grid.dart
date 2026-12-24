import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';
import 'package:project2/grid/modal.dart';
import 'package:project2/pages/car_detail_screen.dart';

class ItemGridWidget extends StatelessWidget {
  const ItemGridWidget({super.key, required this.item, required this.onDelete});
  final ProductModel item;
  final VoidCallback onDelete;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CarDetailScreen(product: item),
            // builder: (_) => Scaffold(
            //   appBar: AppBar(title: Text(item.name)),
            //   body: SingleChildScrollView(
            //     padding: const EdgeInsets.all(12),
            //     child: Card(
            //       margin: EdgeInsets.zero,
            //       clipBehavior: Clip.antiAlias,
            //       child: Column(
            //         crossAxisAlignment: CrossAxisAlignment.stretch,
            //         children: [
            //           Image.asset(item.image, height: 260, fit: BoxFit.cover),
            //           Padding(
            //             padding: const EdgeInsets.all(16),
            //             child: Column(
            //               crossAxisAlignment: CrossAxisAlignment.start,
            //               children: [
            //                 Row(
            //                   children: [
            //                     Expanded(
            //                       child: Text(
            //                         item.name,
            //                         style: const TextStyle(
            //                           fontSize: 22,
            //                           fontWeight: FontWeight.bold,
            //                         ),
            //                       ),
            //                     ),
            //                     const Icon(Icons.star, color: Colors.amber),
            //                     Text(
            //                       item.reating.toString(),
            //                       style: const TextStyle(fontSize: 18),
            //                     ),
            //                   ],
            //                 ),
            //                 const SizedBox(height: 8),
            //                 Row(
            //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                   children: [
            //                     Text(
            //                       '${item.price} TMT',
            //                       style: const TextStyle(
            //                         fontSize: 20,
            //                         fontWeight: FontWeight.bold,
            //                       ),
            //                     ),
            //                     IconButton(
            //                       visualDensity: VisualDensity.compact,
            //                       icon: const Icon(
            //                         Icons.delete_outline,
            //                         color: Colors.red,
            //                         size: 20,
            //                       ),
            //                       onPressed: () {
            //                         showDialog(
            //                           context: context,
            //                           builder: (_) => DeleteWidget(
            //                             title: item.name,
            //                             yes: () {
            //                               Navigator.pop(context);
            //                               onDelete();
            //                             },
            //                             no: () {
            //                               Navigator.pop(context);
            //                             },
            //                           ),
            //                         );
            //                       },
            //                     ),
            //                   ],
            //                 ),
            //               ],
            //             ),
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),
            // ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Image.asset(item.image, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  Text(
                    item.reating.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.price.toString()}:TMT',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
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
                        builder: (_) => DeleteWidget(
                          title: item.name,
                          yes: () {
                            Navigator.pop(context);
                            onDelete();
                          },
                          no: () {
                            Navigator.pop(context);
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
