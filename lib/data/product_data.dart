import 'dart:math';

class ProductRepository {
  final names = [
    "avalon",
    "gelly",
    "genesis",
    "grandeur",
    "lexus",
    "lexus600",
    "m8",
    "maybach",
    "mercedes",
    "porshce",
    "toyota 55",
    "toyota75",
    "toyota80",
  ];
  List<String> images = <String>[
    "assets/avalon.jfif",
    "assets/gelly.webp",
    "assets/genesis.jfif",
    "assets/grandeur.jfif",
    "assets/lexus.jfif",
    "assets/lexus600.jfif",
    "assets/m8.jfif",
    "assets/maybah.webp",
    "assets/mercedes.jfif",
    "assets/porsche.webp",
    "assets/toyota55.jfif",
    "assets/toyota75.jfif",
    "assets/toyota80.jfif",
  ];

  final prices = [
    500000,
    2009099,
    7913479123,
    90090909,
    56372894,
    13112313,
    123123132,
    5600000,
    7800000,
    4500000,
    1230000,
    4523000,
    4300980,
  ];
  final reatings = [
    4.5,
    5.5,
    9.5,
    2.5,
    4.4,
    4.9,
    4.1,
    3.5,
    2.4,
    1.9,
    2.3,
    2.2,
    3.4,
    9.5,
    1.5,
  ];

  Future<List<ProductModel>> getProducts() async {
    Future.delayed(const Duration(seconds: 5));
    List<ProductModel> products = [];
    for (var i = 0; i < 50; i++) {
      final random = Random();
      final randomName = names[random.nextInt(names.length)];
      final randomImage = images[random.nextInt(images.length)];
      final randomPrice = prices[random.nextInt(prices.length)];
      final randomRating = reatings[random.nextInt(reatings.length)];

      products.add(
        ProductModel(
          name: randomName,
          image: randomImage,
          price: randomPrice.toDouble(),
          reating: randomRating.toDouble(),
        ),
      );
    }

    return products;
  }

  Future<ProductDetailMode> getProductDEtail(ProductModel model) async {
    return ProductDetailMode(product: model);
  }
}

class ProductModel {
  final String image;
  final double price;
  final String name;
  final double reating;

  new({
    required this.image,
    required this.price,
    required this.name,
    required this.reating,
  });
}

class ProductDetailMode {
  final ProductModel product;

  new({required this.product});
}
