import 'package:flutter/widgets.dart';
import 'package:project2/data/product_data.dart';

class CarDetailScreen extends StatefulWidget {
  const CarDetailScreen({super.key, required this.product});
  final ProductModel product;
  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
