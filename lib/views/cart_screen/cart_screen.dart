import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/cart_class.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartManager = CartManager();
    return Scaffold(
      appBar: AppBar(title: const Text('سلة التسوق')),
      body: cartManager.cartItems.isEmpty
          ? const Center(child: Text('السلة فارغة'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartManager.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartManager.cartItems[index];
                      return ListTile(
                        leading: const Icon(Icons.shopping_bag),
                        title: Text(item.product.title),
                        subtitle: Text('${item.product.price} د.ع × ${item.quantity}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () => cartManager.updateQuantity(item.product, item.quantity - 1),
                            ),
                            Text('${item.quantity}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () => cartManager.updateQuantity(item.product, item.quantity + 1),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => cartManager.removeFromCart(item.product),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('المجموع: ${cartManager.totalPrice} د.ع', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
    );
  }
}