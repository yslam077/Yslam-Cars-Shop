import 'dart:math';

import 'package:dio/dio.dart';
import 'package:project2/data/category_model.dart';
import 'package:project2/data/category_model_view.dart';

class ProductRepository {
  final Dio dio = Dio();
  List<CategoryModel>? _cacheCategories;
  List<CategoryViewModel>? _cacheCategoryViews;
  final names = [
    "Avalon",
    "Gelly",
    "Genesis",
    "Grandeur",
    "Lexus Es350",
    "Lexus LX600",
    "BMW M8",
    "Maybach",
    "Mercedes",
    "Porshce",
    "Toyota 55",
    "Toyota 75",
    "Toyota 80",
    "Toyota 45",
    "Audi Rs7",
    "BMW M3 Gtr",
    "Bmw M3 competiton",
    "Land Cruiser 200",
    "Lexus is 350",
    "Lexus ls 500",
    "Nissan Patroll",
    "Rolls Royce Culinan",
    "Rolls Royce",
    "Toyota Sienna",
  ];
  // final Map<String, List<String>> galleries = {'lexus': ["assets/lexus.jfif","assets/lexus.jfif","assets/lexus.jfif",]};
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
    "assets/toyota45.jfif",
    "assets/audirs7.jfif",
    "assets/bmw m3 gtr.webp",
    "assets/bmw m3.jfif",
    "assets/land cruiser 200.jfif",
    "assets/lexus is350.jfif",
    "assets/lexus ls500.jfif",
    "assets/patrol.jfif",
    "assets/rolls royce culinan.jfif",
    "assets/rolls royce.jpeg",
    "assets/sienna.jfif",
  ];

  final prices = [
    111111.0,
    123456.0,
    200000.0,
    222222.0,
    300300.0,
    333333.0,
    456789.0,
    500000.0,
    555555.0,
    654321.0,
    700007.0,
    777777.0,
    808808.0,
    888888.0,
    999999.0,
    1000000.0,
    1234567.0,
    2002002.0,
    3333333.0,
    5000005.0,
    7777777.0,
    8888888.0,
    9876543.0,
  ];
  final reatings = [
    4.8,
    4.9,
    4.7,
    5.0,
    4.6,
    4.9,
    4.5,
    4.8,
    4.7,
    4.9,
    4.4,
    4.8,
    4.6,
    5.0,
    4.7,
    4.9,
    4.5,
    4.8,
    4.7,
    4.6,
    4.9,
    4.8,
    4.7,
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

  Future<List<ProductDetailMode>> getProductDEtail(ProductModel model) async {
    Future.delayed(const Duration(milliseconds: 200));
    return [
      ProductDetailMode(
        'polny',
        'awtomat',
        'sedan',
        100000,
        "white",
        2.0,
        99887766,
        true,
        false,
        product: model,
      ),
      ProductDetailMode(
        'polny',
        'awtomat',
        'sedan',
        100000,
        "red",
        2.0,
        99887766,
        true,
        false,
        product: model,
      ),
    ];
  }

  Future<List<CategoryModel>?> getCategories() async {
    if (_cacheCategories != null && _cacheCategories!.isNotEmpty) {
      return _cacheCategories!;
    }

    try {
      final response = await dio.get(
        'https://admin.mbium.com/api/buyer/catalog/categories/tree',
      );

      if (response.statusCode == 200) {
        final result = (response.data['data'] as List)
            .map((item) => CategoryModel.fromJson(item))
            .toList();
        _cacheCategories = result;
        return result;
      }

      Exception('error');
    } catch (e) {
      print(e);
    }
  }

  Future<List<CategoryViewModel>?> getCategorieView() async {
    if (_cacheCategoryViews != null && _cacheCategoryViews!.isNotEmpty) {
      return _cacheCategoryViews;
    }
    try {
      final response = await dio.get(
        'https://admin.mbium.com/api/buyer/catalog/products',
      );
      if (response.statusCode == 200) {
        final result = (response.data['data'] as List)
            .map((item) => CategoryViewModel.fromJson(item))
            .toList();
        _cacheCategoryViews = result;
        return _cacheCategoryViews;
      }
      Exception('error');
    } catch (e) {
      print(e);
    }
    return null;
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
  final String priwod;
  final String karopka;
  final String kuzow;
  final int probeg;
  final String color;
  final double engine;
  final int phone;
  final bool credit;
  final bool obmen;
  new(
    this.priwod,
    this.karopka,
    this.kuzow,
    this.probeg,
    this.color,
    this.engine,
    this.phone,
    this.credit,
    this.obmen, {
    required this.product,
  });
}
