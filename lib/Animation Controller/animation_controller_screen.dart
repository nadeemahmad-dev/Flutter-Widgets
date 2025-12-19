import 'package:flutter/material.dart';

class AnimationControllerScreen extends StatefulWidget {
  const AnimationControllerScreen({super.key});

  @override
  State<AnimationControllerScreen> createState() => _AnimationControllerScreenState();
}

class _AnimationControllerScreenState extends State<AnimationControllerScreen> 
with TickerProviderStateMixin {
late  AnimationController _controller;
late Animation<double> _sizeAnimation;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller=AnimationController(
      vsync: this,
      duration: Duration(seconds: 1)
      );
      _sizeAnimation = Tween<double>(begin: 100, end: 200)
        .chain(CurveTween(curve: Curves.bounceOut))
        .animate(_controller);
     _controller.forward();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Controller'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: AnimatedBuilder(
        animation: _sizeAnimation, 
        builder: (context, child){
          return Container(
            width: _sizeAnimation.value,
            height: _sizeAnimation.value,
            color: Colors.blue,
          );
        }),
    );
  }
}