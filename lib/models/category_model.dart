class CategoryModel {
  final String title;

  CategoryModel({required this.title});

  factory CategoryModel.fromJson(dynamic jsonData) {
    return CategoryModel(
      title: jsonData.toString(), // لأنه بيرجع نص فقط
    );
  }
}
