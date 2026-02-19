import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(product.image, height: 80),
            const SizedBox(height: 10),
            Text(product.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text("\$${product.price}"),
          ],
        ),
      ),
    );
  }
}
