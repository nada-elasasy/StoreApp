import 'package:flutter_test/flutter_test.dart';
import 'package:store_app/models/product.dart';

void main() {
  test('parses a product that has no rating', () {
    final product = Product.fromJson({'id': 1, 'title': 'Bag', 'price': 10});

    expect(product.price, 10.0);
    expect(product.rating, isNull);
  });

  test('reads the rating when present', () {
    final product = Product.fromJson({
      'id': 2,
      'rating': {'rate': 4, 'count': 7},
    });

    expect(product.rating, 4.0);
  });
}
