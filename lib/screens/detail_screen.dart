import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  final Product product;
  final Function(Product) onAdd;

  const DetailScreen({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(product.image, height: 150),
            const SizedBox(height: 20),
            Text(product.name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            Text(product.description),
            const SizedBox(height: 20),
            Text("\$${product.price}",
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                onAdd(product);
                Navigator.pop(context);
              },
              child: const Text("Añadir al carrito de compras"),
            )
          ],
        ),
      ),
    );
  }
}
