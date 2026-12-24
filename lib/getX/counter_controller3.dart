import 'package:get/get.dart';

class CounterController3 extends GetxController {
  var count = 0.obs;
  void increment() => count++;
  void decrement() => count--;
}