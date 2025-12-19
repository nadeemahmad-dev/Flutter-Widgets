

import 'dart:math';

import 'package:flutter/material.dart';

class FlowMenuExample extends StatefulWidget {
  const FlowMenuExample({super.key});

  @override
  _FlowMenuExampleState createState() => _FlowMenuExampleState();
}

class _FlowMenuExampleState extends State<FlowMenuExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<IconData> menuItems = [
    Icons.home,
    Icons.search,
    Icons.settings,
    Icons.person,
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Flow(
          delegate: FlowMenuDelegate(animation: _controller),
          children: menuItems.map((icon) {
            return FloatingActionButton(
              onPressed: _toggleMenu,
              heroTag: icon.toString(),
              child: Icon(icon),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class FlowMenuDelegate extends FlowDelegate {
  final Animation<double> animation;
  FlowMenuDelegate({required this.animation}) : super(repaint: animation);

  @override
  void paintChildren(FlowPaintingContext context) {
    double radius = 120 * animation.value; // menu radius
    double angleStep = pi / (context.childCount - 1); // half circle layout

    for (int i = 0; i < context.childCount; i++) {
      final x = radius * cos(i * angleStep) + 150;
      final y = radius * sin(i * angleStep) + 150;
      context.paintChild(
        i,
        transform: Matrix4.translationValues(x, y, 0),
      );
    }
  }

  @override
  bool shouldRepaint(FlowMenuDelegate oldDelegate) => true;
}
