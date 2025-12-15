import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 36) / 2;

    return Container(
      width: itemWidth,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Center(
            child: Image.network(
              product.image,
              height: 80,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.image, size: 80, color: Colors.grey),
            ),
          ),

          SizedBox(height: 8),

          // Title
          Text(
            product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),

          SizedBox(height: 6),

          // Price
          Text(
            "\$${product.price.toStringAsFixed(2)}",
            style: TextStyle(
                color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
          ),

          SizedBox(height: 6),

          // Rating
          Row(
            children: [
              Icon(Icons.star, color: Colors.orange, size: 15),
              SizedBox(width: 4),
              Text("${product.rating} (${product.ratingCount})",
                  style: TextStyle(fontSize: 12)),
            ],
          ),

          SizedBox(height: 10),

          // Button
          SizedBox(
            width: double.infinity,
            height: 34,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Thêm vào giỏ",
                style: TextStyle(fontSize: 13, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}