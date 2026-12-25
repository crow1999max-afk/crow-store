import 'package:flutter/material.dart';

class VideoLiveNews extends StatelessWidget {
  const VideoLiveNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('فيديو مباشر')),
      body: const Center(child: Text('قسم الفيديو المباشر')),
    );
  }
}