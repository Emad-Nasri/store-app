import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:store_app/providers/favorites_provider.dart';
import 'package:store_app/widgets/custom_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  static const String id = '/FavoritesPage';

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();
    final items = fav.items;

    if (items.isEmpty) {
      return const Center(child: Text('not found favorites products'));
    }

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 65),
      child: GridView.builder(
        itemCount: items.length,
        clipBehavior: Clip.none,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          crossAxisSpacing: 10,
          mainAxisSpacing: 100,
        ),
        itemBuilder: (context, index) {
          return CustomCard(product: items[index]);
        },
      ),
    );
  }
}
