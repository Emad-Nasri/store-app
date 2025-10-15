import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/get_all_product_service.dart';
import 'package:store_app/widgets/custom_card.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});
  static const String id = '/ProductPage';

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  late Future<List<ProductModel>> _future;
  String? category; // لحفظ اسم الكاتيجوري

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    category = ModalRoute.of(context)!.settings.arguments as String?;
    _future = category == null
        ? AllProductsService().getAllProducts()
        : AllProductsService().getProductsByCategory(category!);
  }

  Future<void> _reload() async {
    setState(() {
      _future = category == null
          ? AllProductsService().getAllProducts()
          : AllProductsService().getProductsByCategory(category!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category ?? "All Products")),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 100),
        child: FutureBuilder<List<ProductModel>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error:\n${snapshot.error}'));
            }
            final productsList = snapshot.data ?? [];
            if (productsList.isEmpty) {
              return const Center(child: Text('No products found'));
            }

            return RefreshIndicator(
              onRefresh: _reload,
              child: GridView.builder(
                itemCount: productsList.length,
                clipBehavior: Clip.none,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.24,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  return CustomCard(product: productsList[index]);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
