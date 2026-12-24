import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetXExample extends StatelessWidget {
  const GetXExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('GetX State Management'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.snackbar('GetX', 'Hello from GetX!'),
              child: const Text('Show Snackbar'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.defaultDialog(title: 'Dialog', content: const Text('GetX Dialog')),
              child: const Text('Show Dialog'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.to(() => const Scaffold(body: Center(child: Text('New Page')))),
              child: const Text('Navigate'),
            ),
          ],
        ),
      ),
    );
  }
}