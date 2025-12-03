import 'package:flutter/material.dart';
import 'dart:math';

class AnimatedScreens extends StatefulWidget {
  const AnimatedScreens ({super.key});

  @override
  State<AnimatedScreens> createState() => _AnimatedScreensState();
}

class _AnimatedScreensState extends State<AnimatedScreens> {
  double width = 50;
  double height = 50;
  Color color = const Color.fromARGB(255, 224, 144, 238);
  double borderRaius =10.0;

  void changeShape (){
    final random = Random();
    width = random.nextInt(300)+50;
    height = random.nextInt(300)+50;
    borderRaius = random.nextInt(300)+50;

    color = Color.fromRGBO(
      random.nextInt(255), 
      random.nextInt(255), 
      random.nextInt(255), 
      1
      );

    setState(() {
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animated container'),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          width: width <= 0 ? 0:width,
          height: height <= 0 ? 0:height,
          decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(borderRaius <=0 ? 0:borderRaius)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:()=> changeShape(),
        child: const Icon(Icons.play_arrow_rounded),
        ));
  }
}