import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon(
                  isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: onFavorite,
              ),
            ),

            Expanded(
              child: Image.asset(product.image),
            ),

            Text(
              product.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          
            Text(product.status),

            Text("\$${product.price}"),
          ],
        ),
      ),
    );
  }

}