import 'package:flutter/material.dart';
class AlignScreen extends StatelessWidget {
  const AlignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.red,
                child: Center(child: Text(' Center Align')),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.amber,
                child: Center(child: Text(' Bottom Right')),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.green,
                child: Center(child: Text(' Bottom left')),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.green,
                child: Center(child: Text('Center Right')),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.cyanAccent,
                child: Center(child: Text('Top Left')),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.blue,
                child: Center(child: Text('Top Right')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}