import 'package:get/get.dart';

class GetLanguage extends GetxController {
  var isArabic = false.obs;

  void toggleLanguage() {
    isArabic.value = !isArabic.value;
    if (isArabic.value) {
      Get.updateLocale(const Locale('ar', 'IQ'));
    } else {
      Get.updateLocale(const Locale('en', 'US'));
    }
  }
}