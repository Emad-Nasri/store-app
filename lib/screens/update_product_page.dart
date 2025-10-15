import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product.dart';
import 'package:store_app/widgets/custom_button.dart';
import 'package:store_app/widgets/custom_from_text_field.dart';

class UpdateProductPage extends StatefulWidget {
  const UpdateProductPage({super.key});
  static const String id = '/UpdateProductPage';

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  String? productName, desc, image, price;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    if (args is! ProductModel) {
      // حماية من الكراش + رسالة واضحة
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'Update Product',
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('not found a product'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('back'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final product = args as ProductModel;

    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'Update Product',
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 100),
                CustomTextField(
                  onChanged: (data) => productName = data,
                  hintText: 'Product Name',
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  onChanged: (data) => desc = data,
                  hintText: 'Description',
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  inputType: TextInputType.number,
                  onChanged: (data) => price = data,
                  hintText: 'Price',
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  onChanged: (data) => image = data,
                  hintText: 'Image',
                ),
                const SizedBox(height: 50),
                CustomButton(
                  text: 'Update',
                  onTap: () async {
                    isLoading = true;
                    setState(() {});
                    try {
                      final updated = await UpdateProductService()
                          .updateProduct(
                            id: product.id,
                            title: productName?.trim().isNotEmpty == true
                                ? productName!.trim()
                                : product.title,
                            price: price?.trim().isNotEmpty == true
                                ? price!.trim()
                                : product.price.toString(),
                            desc: desc?.trim().isNotEmpty == true
                                ? desc!.trim()
                                : product.description,
                            image: image?.trim().isNotEmpty == true
                                ? image!.trim()
                                : product.image,
                            category: product.category,
                          );

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم التحديث بنجاح')),
                        );
                        Navigator.pop(
                          context,
                          updated,
                        ); // <— رجّعنا ProductModel المحدّث
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error update: $e')),
                        );
                      }
                    } finally {
                      isLoading = false;
                      if (mounted) setState(() {});
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateProduct(ProductModel product) async {
    await UpdateProductService().updateProduct(
      id: product.id,
      title: productName?.trim().isNotEmpty == true
          ? productName!.trim()
          : product.title,
      price: price?.trim().isNotEmpty == true
          ? price!.trim()
          : product.price.toString(),
      desc: desc?.trim().isNotEmpty == true
          ? desc!.trim()
          : product.description,
      image: image?.trim().isNotEmpty == true ? image!.trim() : product.image,
      category: product.category,
    );
  }
}
