import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'image_picker_controller.dart';

class ImagePickerScreen extends StatelessWidget {
  const ImagePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ImagePickerController());
    return Scaffold(
      appBar: AppBar(title: const Text('Pick Image')),
      body: Center(
        child: Obx(() => controller.imagePath.value.isEmpty
          ? const Text('No image selected')
          : Image.network(controller.imagePath.value)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final picker = ImagePicker();
          final image = await picker.pickImage(source: ImageSource.gallery);
          if (image != null) {
            controller.setImagePath(image.path);
          }
        },
        child: const Icon(Icons.camera),
      ),
    );
  }
}