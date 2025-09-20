import 'package:flutter/material.dart';
import 'package:image_viewer_page/image_viewer_page.dart';
import 'package:video_player/video_player.dart';

class Imge extends StatefulWidget {
  const Imge({super.key});

  @override
  State<Imge> createState() => _ImgeState();
}

class _ImgeState extends State<Imge> {
  late VideoPlayerController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller=VideoPlayerController.asset("asset/Screen Recording 2025-09-15 180301.mp4")
    ..initialize().then((_){
      setState(() { });
      controller.play();
    });
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  // Your image list
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Image Viewer Example")),
      body:Center(
        child: controller.value.isInitialized?AspectRatio(
            aspectRatio:controller.value.aspectRatio,
        child: VideoPlayer(controller),):
        CircularProgressIndicator(),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        setState(() {
          controller.value.isPlaying?controller.pause():controller.play();
        });
      },
        child: Icon(
        controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
      ),),
    );
  }
}
