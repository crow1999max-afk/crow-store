import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/cart_class.dart';
import '../../model/model_class_product.dart';

class DetailScreen extends StatelessWidget {
  final ProductModelClass product;
  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.shopping_bag, size: 100),
            const SizedBox(height: 16),
            Text(product.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('${product.price} د.ع', style: const TextStyle(fontSize: 20, color: Colors.red)),
            const SizedBox(height: 16),
            Text(product.description),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  CartManager().addToCart(product);
                  Get.snackbar('تم', 'تمت إضافة ${product.title} إلى السلة');
                },
                child: const Text('أضف إلى السلة'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}