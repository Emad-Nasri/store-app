import 'package:store_app/helper/api.dart';
import 'package:store_app/models/category_model.dart';

class AllCategoriesService {
  Future<List<CategoryModel>> getAllCategories() async {
    List<dynamic> data = await Api().get(
      url: 'https://fakestoreapi.com/products/categories',
    );

    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
