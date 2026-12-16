import 'dart:convert';

import 'package:aula_01/features/store/domain/entities/product.dart';
import 'package:http/http.dart' as http;

class ProductRepository {
  Future<List<Product>> getAll() async {
    final Uri uri = Uri.parse('https://dummyjson.com/products');
    final http.Response response = await http.get(uri);

    final List<Product> produtos = [];
    if (response.statusCode == 200) {
      final productsAsMap = jsonDecode(response.body);

      for (Map pro in productsAsMap['products']) {
        Product prod = Product(
          identifier: pro['id'],
          name: pro['title'],
          category: pro['category'],
          price: pro['price'],
          rating: pro['rating'],
          url: pro['thumbnail'],
        );
        produtos.add(prod);
      }
    } else {
      throw Exception();
    }

    return produtos;
  }

  Future<List<Product>> search({required String text}) async {
    final Uri uri = Uri.parse('https://dummyjson.com/products/search?q=$text');
    final http.Response response = await http.get(uri);

    final List<Product> produtos = [];

    if (response.statusCode == 200) {
      if (text.length > 3) {
        final productsAsMap = jsonDecode(response.body);

        for (Map pro in productsAsMap['products']) {
          Product prod = Product(
            identifier: pro['id'],
            name: pro['title'],
            category: pro['category'],
            price: pro['price'],
            rating: pro['rating'],
            url: pro['thumbnail'],
          );
          produtos.add(prod);
        }
      }
    } else {
      throw Exception();
    }

    return produtos;
  }
}
