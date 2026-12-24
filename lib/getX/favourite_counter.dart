import 'package:get/get.dart';

class FavouriteCounter extends GetxController {
  var count = 0.obs;

  void increment() => count++;
  void decrement() => count--;
  void setCount(int value) => count.value = value;
}