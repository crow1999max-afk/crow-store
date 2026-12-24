import 'package:get/get.dart';

class ImagePickerController extends GetxController {
  var imagePath = ''.obs;

  void setImagePath(String path) {
    imagePath.value = path;
  }

  void clearImage() {
    imagePath.value = '';
  }
}