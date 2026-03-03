import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerse_app/providers/product_provider.dart';
import 'package:ecommerse_app/providers/favorites_provider.dart';
import 'package:ecommerse_app/widgets/products_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allProducts = context.watch<ProductProvider>().products;
    final favorites = context.watch<FavoritesProvider>();
    final favoriteProducts = favorites.getFavoriteProducts(allProducts);

    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites'),
        elevation: 0,
      ),
      body: favoriteProducts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border_rounded,
                    size: 64,
                    color: Colors.grey[300],
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No favorite products',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add items to your favorites',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Continue Shopping'),
                  ),
                ],
              ),
            )
          : CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.all(16),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (_, index) =>
                          ProductCard(product: favoriteProducts[index]),
                      childCount: favoriteProducts.length,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
