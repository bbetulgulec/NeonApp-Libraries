import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Lotties extends StatefulWidget {
  const Lotties({super.key});

  @override
  State<Lotties> createState() => _LottiesState();
}

class _LottiesState extends State<Lotties> with SingleTickerProviderStateMixin {
  String imagePath =
      "https://res.cloudinary.com/aenetworks/image/upload/c_fill,ar_2,w_3840,h_1920,g_auto/dpr_auto/f_auto/q_auto:eco/v1/wwii-battles-gettyimages-538297253?_a=BAVAZGID0";

  late AnimationController _controller;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 10))
          ..addListener(() {
            setState(() {});
          });
  }

  void _toggleAnimation() {
    if (isPlaying) {
      _controller.stop();
    } else {
      // kaldığı yerden devam eder
      _controller.forward();
    }
    setState(() => isPlaying = !isPlaying);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double blurValue = 10 - (_controller.value * 10);
    double percent = ((10 - blurValue) / 10 * 100);

    return Scaffold(
      appBar: AppBar(title: const Center(child: Text("Lottie"))),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Lottie.asset(
                controller: _controller,
                "assets/images/yukleme.json",
                width: 100,
                onLoaded: (composition) {
                  _controller.duration = composition.duration;
                },
              ),
            ),
            ElevatedButton(
              onPressed: _toggleAnimation,
              child: Text(isPlaying ? "Duraklat" : "Keskinleştir"),
            ),
            Text(
              "Keskinlik: ${percent.toStringAsFixed(0)}%",
              style: const TextStyle(fontSize: 18),
            ),
            ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: blurValue,
                sigmaY: blurValue,
              ),
              child: Image.network(imagePath),
            ),
          ],
        ),
      ),
    );
  }
}
