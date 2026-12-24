import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'model_class_product.dart';

class CartItem {
  final ProductModelClass product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  Map<String, dynamic> toJson() => {
    'product': product.toJson(),
    'quantity': quantity,
  };

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    product: ProductModelClass.fromJson(json['product']),
    quantity: json['quantity'] ?? 1,
  );
}

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  List<CartItem> _cartItems = [];
  List<CartItem> get cartItems => _cartItems;

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(ProductModelClass product) {
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItem(product: product));
    }
    saveCartToLocalStorage();
  }

  void removeFromCart(ProductModelClass product) {
    _cartItems.removeWhere((item) => item.product.id == product.id);
    saveCartToLocalStorage();
  }

  void updateQuantity(ProductModelClass product, int quantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (quantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index].quantity = quantity;
      }
    }
    saveCartToLocalStorage();
  }

  void clearCart() {
    _cartItems.clear();
    saveCartToLocalStorage();
  }

  Future<void> saveCartToLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = _cartItems.map((item) => item.toJson()).toList();
    await prefs.setString('cart_items', json.encode(cartJson));
  }

  Future<void> loadCartFromLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final cartString = prefs.getString('cart_items');
    if (cartString != null) {
      final List<dynamic> cartJson = json.decode(cartString);
      _cartItems = cartJson.map((item) => CartItem.fromJson(item)).toList();
    }
  }
}