import 'package:carrito_compras/features/shop/application/product_notifier.dart';
import 'package:carrito_compras/features/shop/presentation/pages/add_product_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductListPage extends ConsumerWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final products = ref.watch(productProvider);
    final notifier = ref.read(productProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text('Productos'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddProductPage()),
            ),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: products.isEmpty
          ? Center(child: Text('No hay productos'))
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(product.name),
                    subtitle: Text(product.price.toString()),
                    leading: IconButton(
                      onPressed: () {
                        notifier.removeProduct(product.id);
                      },
                      icon: Icon(Icons.delete),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (product.quantity > 0) {
                              notifier.updateQuantity(
                                product.id,
                                product.quantity - 1,
                              );
                            }
                          },
                          icon: Icon(Icons.remove_circle_outline),
                        ),
                        Text(product.quantity.toString()),
                        IconButton(
                          onPressed: () {
                            notifier.updateQuantity(
                              product.id,
                              product.quantity + 1,
                            );
                          },
                          icon: Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
