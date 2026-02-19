import 'package:flutter/material.dart';
import '../models/product.dart';
class CartScreen extends StatelessWidget {
  final List<Product> cart;
  final VoidCallback onClear;

  const CartScreen({super.key, required this.cart, required this.onClear});
  double get total =>
      cart.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mi Carrito de compras")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final product = cart[index];
                return ListTile(
                  leading: Image.network(product.image, width: 70),
                  title: Text(product.name),
                  trailing: Text("\$${product.price}"),
                );
              },
            ),
          ),
          Text("Total: \$${total.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              onClear();
              Navigator.pop(context);
            },
            child: const Text("Pagar"),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
