import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'counter_controller2.dart';

class CounterExample2 extends StatelessWidget {
  const CounterExample2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController2());
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Example 2')),
      body: Center(
        child: Obx(() => Text('Count: ${controller.count}', style: const TextStyle(fontSize: 30))),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: controller.increment, child: const Icon(Icons.add)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: controller.decrement, child: const Icon(Icons.remove)),
        ],
      ),
    );
  }
}