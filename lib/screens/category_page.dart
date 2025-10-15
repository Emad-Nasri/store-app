import 'package:flutter/material.dart';
import 'package:store_app/models/category_model.dart';
import 'package:store_app/services/all_categories_service.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});
  static const String id = '/CategoryPage';

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late Future<List<CategoryModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = AllCategoriesService().getAllCategories();
  }

  Future<void> _reload() async {
    setState(() {
      _future = AllCategoriesService().getAllCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        child: FutureBuilder<List<CategoryModel>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error:\n${snapshot.error}'));
            }
            final categoriesList = snapshot.data ?? [];
            if (categoriesList.isEmpty) {
              return const Center(child: Text('No Categories Found'));
            }

            return RefreshIndicator(
              onRefresh: _reload,
              child: GridView.builder(
                itemCount: categoriesList.length,
                clipBehavior: Clip.none,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/ProductPage',
                        arguments: categoriesList[index].title,
                      );
                    },
                    child: Card(
                      child: Center(
                        child: Text(
                          categoriesList[index].title,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
