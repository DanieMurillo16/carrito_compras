import 'package:carrito_compras/features/shop/application/product_notifier.dart';
import 'package:carrito_compras/features/shop/domain/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddProductPage extends ConsumerStatefulWidget {
  const AddProductPage({super.key});

  @override
  ConsumerState<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends ConsumerState<AddProductPage> {
  final _fromkey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(productProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text('Agregar nuevo producto')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _fromkey,
          child: Column(
            spacing: 10,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nombre producto',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese un nombre' : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Precio producto',
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese un precio' : null,
              ),
              SizedBox(
                width: double.infinity,
                // height: 40,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    if (_fromkey.currentState!.validate()) {
                      final product = Product(
                        id: DateTime.now().microsecondsSinceEpoch.toString(),
                        name: _nameController.text,
                        price: double.parse(_priceController.text),
                      );
                      notifier.addProduct(product);
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    'Crear Producto',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
