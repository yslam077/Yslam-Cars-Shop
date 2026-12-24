import 'package:material_ui/material_ui.dart';
import 'package:project2/data/product_data.dart';

class CarDetailScrenn2 extends StatefulWidget {
  const CarDetailScrenn2({super.key, required this.product});
  final ProductModel product;

  @override
  State<CarDetailScrenn2> createState() => _CarDetailScrenn2State();
}

class _CarDetailScrenn2State extends State<CarDetailScrenn2> {
  late final Future<List<ProductDetailMode>> details;
  @override
  Widget build(BuildContext context) {
    final details = ProductRepository().getProductDEtail(widget.product);
    return FutureBuilder<List<ProductDetailMode>>(
      future: details,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text('maglumat tapylmady');
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final d = snapshot.data!.first;
        return SizedBox(
          width: double.infinity,
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  row('Priwod', d.priwod),
                  row('Karobka', d.karopka),
                  row('Kuzow', d.kuzow),
                  row('Probeg', '${d.probeg} KM'),
                  row('Renki', d.color),
                  row('Engine', '${d.engine} L'),
                  row('Telefon', '+993 ${d.phone}'),
                  row('Kredit', d.credit ? 'bar' : 'yok'),
                  row('Обмен', d.obmen ? 'bar' : 'yok'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
