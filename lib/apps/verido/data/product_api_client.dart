import 'dart:convert';

import 'package:flutter_erp/apps/wonders/logic/common/http_client.dart';

import '../models/product.dart';

class ProductApiClient {
  static const _productsUrl =
      'https://my-json-server.typicode.com/zahidalidev/fakeProduct/products';

  Future<List<Product>> fetchProducts() async {
    return _getLocalProducts();
    final response = await HttpClient.get(_productsUrl);

    if (response.statusCode != 200 || response.body == null) {
      throw Exception(
        'No se pudieron cargar los productos. '
        'Código HTTP: ${response.statusCode}',
      );
    }

    final data = jsonDecode(response.body!) as List<dynamic>;

    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  List<Product> _getLocalProducts() {
    const List<Map<String, dynamic>> items = [
      {
        'id': 1,
        'title': 'Card 1 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 2,
        'title': 'Card 2 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 3,
        'title': 'Card 3 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 4,
        'title': 'Card 4 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 5,
        'title': 'Card 5 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 6,
        'title': 'Card 6 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
      {
        'id': 7,
        'title': 'Card 7 Title',
        'description':
            'Greyhound divisively hello coldly wonderfully marginally far upon excluding.',
      },
    ];

    return items.map(Product.fromJson).toList();
  }
}
