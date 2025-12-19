import 'package:flutter/material.dart';

class AnimatedContainerScreen extends StatefulWidget {
  const AnimatedContainerScreen({super.key});

  @override
  State<AnimatedContainerScreen> createState() => _AnimatedContainerScreenState();
}

class _AnimatedContainerScreenState extends State<AnimatedContainerScreen> {
  bool _isBig=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animateed Container'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _isBig = !_isBig;
            });
          },
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            curve: Curves.easeInOutCubic,
            width: _isBig ? 200 : 100,
            height: _isBig ? 200 : 100,
            decoration: BoxDecoration(
              color: _isBig ? Colors.blue : Colors.orange,
              borderRadius: BorderRadius.circular(_isBig ? 0 : 30),
            ),
          ),
        ),
      ),
    );
  }
}