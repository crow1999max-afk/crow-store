import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'counter_controller3.dart';

class CounterExample3 extends StatelessWidget {
  const CounterExample3({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController3());
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Example 3')),
      body: Center(
        child: Obx(() => Text('Count: ${controller.count}', style: const TextStyle(fontSize: 30))),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.count.value = 0,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}