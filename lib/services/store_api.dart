import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:store_app/models/product.dart';

class StoreApi {
  static const _base = 'https://fakestoreapi.com/products';
  static const _headers = {'Content-Type': 'application/json'};

  Future<List<Product>> getProducts() async {
    final data = _decode(await http.get(Uri.parse(_base))) as List;
    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Product> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse(_base),
      headers: _headers,
      body: jsonEncode(product.toJson()),
    );
    final data = _decode(response) as Map<String, dynamic>;
    return Product.fromJson({...product.toJson(), ...data});
  }

  Future<Product> updateProduct(Product product) async {
    final response = await http.put(
      Uri.parse('$_base/${product.id}'),
      headers: _headers,
      body: jsonEncode(product.toJson()),
    );
    _decode(response);
    return product;
  }

  dynamic _decode(http.Response response) {
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Request failed (${response.statusCode})');
    }
    return jsonDecode(response.body);
  }
}
