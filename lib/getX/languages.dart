import 'package:get/get.dart';

class Languages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'hello': 'Hello',
      'home': 'Home',
      'cart': 'Cart',
      'favorites': 'Favorites',
      'profile': 'Profile',
      'settings': 'Settings',
      'logout': 'Logout',
      'add_product': 'Add Product',
      'search': 'Search',
      'price': 'Price',
      'quantity': 'Quantity',
    },
    'ar_IQ': {
      'hello': 'مرحباً',
      'home': 'الرئيسية',
      'cart': 'السلة',
      'favorites': 'المفضلة',
      'profile': 'الملف الشخصي',
      'settings': 'الإعدادات',
      'logout': 'تسجيل الخروج',
      'add_product': 'إضافة منتج',
      'search': 'بحث',
      'price': 'السعر',
      'quantity': 'الكمية',
    },
  };
}