import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/cart_class.dart';
import '../../model/model_class_product.dart';
import '../../model/theme_controller_class.dart';
import '../../model/user_profile_manager.dart';
import '../add_product/add_product.dart';
import '../cart_screen/cart_screen.dart';
import '../favourite_screen/favourite_screen.dart';
import '../log_in/log_in.dart';
import 'detail_screen.dart';
import 'widget_home_screen.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  const HomeScreen({super.key, required this.name});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProductModelClass> productsList = [];
  Set<int> favouriteProducts = {};
  List<ProductModelClass> filteredProductsList = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDefaultProducts();
    filteredProductsList = List.from(productsList);
    SharedPreferences.getInstance().then((prefs) {
      String? userEmail = prefs.getString('logged_in_user');
      if (userEmail != null) {
        _loadProducts(userEmail);
      }
    });
  }

  void _loadDefaultProducts() {
    productsList = [
      ProductModelClass(id: 1, image: '', title: 'لابتوب', price: 64000, description: 'لابتوب حديث بمواصفات عالية', quantity: 5),
      ProductModelClass(id: 2, image: '', title: 'كمبيوتر', price: 15000, description: 'كمبيوتر مكتبي متكامل', quantity: 5),
      ProductModelClass(id: 3, image: '', title: 'روبوت', price: 124000, description: 'روبوت ذكي متعدد الاستخدامات', quantity: 5),
      ProductModelClass(id: 4, image: '', title: 'هاتف ذكي', price: 5600, description: 'هاتف ذكي بشاشة كبيرة', quantity: 5),
      ProductModelClass(id: 5, image: '', title: 'ذكاء اصطناعي', price: 98000, description: 'برنامج ذكاء اصطناعي متطور', quantity: 5),
    ];
  }

  void _deleteProduct(ProductModelClass product) {
    setState(() {
      productsList.remove(product);
      filteredProductsList = List.from(productsList);
    });
  }

  void _searchAndFilter(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProductsList = List.from(productsList);
      } else {
        filteredProductsList = productsList.where((p) => p.title.toLowerCase().contains(query.toLowerCase())).toList();
      }
    });
  }

  Future<void> _saveProducts(String userEmail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String productsJson = json.encode(productsList.map((e) => e.toJson()).toList());
    await prefs.setString('products_$userEmail', productsJson);
  }

  Future<void> _loadProducts(String userEmail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? productsJson = prefs.getString('products_$userEmail');
    if (productsJson != null) {
      List<dynamic> products = json.decode(productsJson);
      setState(() {
        productsList = products.map((p) => ProductModelClass.fromJson(p)).toList();
        filteredProductsList = List.from(productsList);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('متجر الغراب'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.to(() => const CartScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.to(() => const FavouriteScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'بحث عن منتج...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
              ),
              onChanged: _searchAndFilter,
            ),
          ),
          Expanded(
            child: filteredProductsList.isEmpty
                ? const Center(child: Text('لا توجد منتجات'))
                : ListView.builder(
                    itemCount: filteredProductsList.length,
                    itemBuilder: (context, index) {
                      final product = filteredProductsList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          leading: const Icon(Icons.shopping_bag, size: 40),
                          title: Text(product.title),
                          subtitle: Text('${product.price} د.ع'),
                          trailing: IconButton(
                            icon: const Icon(Icons.add_shopping_cart),
                            onPressed: () {
                              CartManager().addToCart(product);
                              Get.snackbar('تم', 'تمت إضافة ${product.title} إلى السلة');
                            },
                          ),
                          onTap: () => Get.to(() => DetailScreen(product: product)),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddProduct()),
        child: const Icon(Icons.add),
      ),
    );
  }
}