import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'get_language.dart';

class DisplayLanguage extends StatelessWidget {
  final String enText;
  final String arText;

  const DisplayLanguage({
    super.key,
    required this.enText,
    required this.arText,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GetLanguage>(
      init: GetLanguage(),
      builder: (controller) {
        return Text(
          controller.isArabic.value ? arText : enText,
          style: const TextStyle(fontSize: 16),
        );
      },
    );
  }
}