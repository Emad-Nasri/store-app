import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/providers/favorites_provider.dart';
import 'package:store_app/screens/shell.dart';
import 'package:store_app/screens/update_product_page.dart';
import 'package:store_app/screens/product_page.dart'; // ✨ استدعاء ProductPage

void main() {
  runApp(const StoreApp());
}

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FavoritesProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          Shell.id: (context) => const Shell(),
          UpdateProductPage.id: (context) => const UpdateProductPage(),
          ProductPage.id: (context) =>
              const ProductPage(), // ✨ أضفت ProductPage
        },
        // خلي البداية على الشِل
        initialRoute: Shell.id,
      ),
    );
  }
}
