import 'package:flutter/material.dart';

class HeroWidgetScreen extends StatelessWidget {
  const HeroWidgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hero Widget Screen 1'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SecondScreen()),
          );
        },
        child: Center(
          child: Hero(
            tag: 'image-tag',
            child: Image.network(
              width: 150,
              'https://images.unsplash.com/photo-1541783245831-57d6fb0926d3?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
            ),
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Screen'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
        child: Hero(
          tag: 'image-tag',
          
          flightShuttleBuilder:
              (flightContext, animation, direction, fromContext, toContext) {
                return RotationTransition(
                  turns: animation,
                  child: toContext.widget, // animate to target widget
                );
              },
          child: Image.network(
            width: 300,
            'https://images.unsplash.com/photo-1541783245831-57d6fb0926d3?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          ),
        ),
      ),
    );
  }
}
