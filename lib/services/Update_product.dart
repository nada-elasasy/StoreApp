import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class UpdateProductservice {
  Future<ProductModel> updateProduct({
    required title,
    required price,
    required desc,
    required image,
    required int id,
    required category,
  }) async {
    print('product id = $id');
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        {
          'title': title,
          'price': price,
          'description': desc,
          'image': image,
          'category': category,
        },
      },
    );
    return ProductModel.fromJson(data);
  }
}
