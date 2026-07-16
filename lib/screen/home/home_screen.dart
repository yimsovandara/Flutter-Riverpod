import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_project/providers/products_providers/products_provider.dart';

import '../../providers/cart_providers/cart_providers.dart';
import '../../shared/card_icons.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allproducts = ref.watch(productsProvider);
    final cardProducts = ref.watch(cartProvider);
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text("Sale Products"),
        actions: [CardIcons(itemCount: cardProducts.length)],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: allproducts.length,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey[300],
              ),

              child: Column(
                children: [
                  if (allproducts[index].image.isNotEmpty)
                    Image.asset(
                      allproducts[index].image,
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    )
                  else
                    Icon(Icons.picture_as_pdf, size: 100),
                  Text(
                    allproducts[index].name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${allproducts[index].price}",
                    style: TextStyle(color: Colors.green, fontSize: 14),
                  ),
                  if (cardProducts.contains(allproducts[index]))
                    TextButton(
                      onPressed: () {
                        ref
                            .read(cartProvider.notifier)
                            .removeFromCart(allproducts[index]);
                      },
                      child: Text("Remove"),
                    )
                  else
                    TextButton(
                      onPressed: () {
                        ref
                            .read(cartProvider.notifier)
                            .addToCart(allproducts[index]);
                      },
                      child: Text("Add to Cart"),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
