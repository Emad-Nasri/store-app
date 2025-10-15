import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class UpdateProductService {
  Future<ProductModel> updateProduct({
    required String title,
    required String price,
    required String desc,
    required String image,
    required String category,
    required int id,
  }) async {
    // تأكيد على أن id صحيح
    final safeId = id;

    final data = await Api().put(
      url: 'https://fakestoreapi.com/products/$safeId',
      body: {
        'title': title,
        'price': double.tryParse(price) ?? 0.0,
        'description': desc,
        'image': image,
        'category': category,
      },
    );
    return ProductModel.fromJson(data);
  }
}
